-- =====================================================
-- ARGOS - criação das tabelas (escopo SLA)
-- Rode ESTE arquivo primeiro e depois o script_inserts_SLA.sql
-- ATENÇÃO: os DROP TABLE abaixo apagam as tabelas e os dados
-- existentes em argos_db para o script poder ser re-executado.
-- =====================================================

CREATE DATABASE IF NOT EXISTS argos_db;
USE argos_db;

DROP TABLE IF EXISTS Alerta;
DROP TABLE IF EXISTS indisponibilidade;
DROP TABLE IF EXISTS Contrato_SLA;
DROP TABLE IF EXISTS componente;
DROP TABLE IF EXISTS tipo_componente;
DROP TABLE IF EXISTS dispositivo;
DROP TABLE IF EXISTS modelo;
DROP TABLE IF EXISTS categoria;
DROP TABLE IF EXISTS usuario_empresa;
DROP TABLE IF EXISTS usuario;
DROP TABLE IF EXISTS empresa_fornecedora;
DROP TABLE IF EXISTS empresa_cliente;


-- -----------------------------------------------------
-- Empresas
-- -----------------------------------------------------
CREATE TABLE empresa_cliente (
    id_empresa INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nome_fantasia VARCHAR(100) NOT NULL,
    cnpj VARCHAR(18) NOT NULL UNIQUE,
    criacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE empresa_fornecedora (
    id_empresa_fornecedora INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nome_fantasia VARCHAR(100) NOT NULL,
    cnpj VARCHAR(18) NOT NULL UNIQUE,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);


-- -----------------------------------------------------
-- Usuários
-- -----------------------------------------------------
CREATE TABLE usuario (
    id_usuario INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    gestor_id INT,
    nome VARCHAR(250),
    email VARCHAR(250) NOT NULL UNIQUE,
    senha_hash VARCHAR(250),
    cargo VARCHAR(200) DEFAULT 'analista',
    ativo TINYINT(1) NOT NULL DEFAULT TRUE,
    token VARCHAR(100),
    criacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fk_empresa_fornecedora INT NOT NULL,

    CONSTRAINT fk_usuario_gestor
        FOREIGN KEY (gestor_id)
        REFERENCES usuario(id_usuario),

    CONSTRAINT fk_usuario_empresa_fornecedora
        FOREIGN KEY (fk_empresa_fornecedora)
        REFERENCES empresa_fornecedora(id_empresa_fornecedora),

    INDEX fk_usuario_gestor_idx (gestor_id),
    INDEX fk_usuario_empresa_fornecedora_idx (fk_empresa_fornecedora)
);


CREATE TABLE usuario_empresa (
    usuario_id INT NOT NULL,
    empresa_id INT NOT NULL,
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (usuario_id, empresa_id),

    CONSTRAINT fk_usuario_empresa_usuario
        FOREIGN KEY (usuario_id)
        REFERENCES usuario(id_usuario),

    CONSTRAINT fk_usuario_empresa_empresa
        FOREIGN KEY (empresa_id)
        REFERENCES empresa_cliente(id_empresa),

    INDEX fk_usuario_empresa_empresa_idx (empresa_id)
);


-- -----------------------------------------------------
-- Catálogo de equipamentos
-- -----------------------------------------------------
CREATE TABLE categoria (
    id_categoria INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nome VARCHAR(250) NOT NULL UNIQUE,
    criacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE modelo (
    id_modelo INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    categoria_id INT NOT NULL,
    nome_modelo VARCHAR(120) NOT NULL UNIQUE,
    sku VARCHAR(100) UNIQUE,
    criacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_modelo_categoria
        FOREIGN KEY (categoria_id)
        REFERENCES categoria(id_categoria),

    INDEX fk_modelo_categoria_idx (categoria_id)
);

CREATE TABLE dispositivo (
    id_dispositivo INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    empresa_id INT NOT NULL,
    modelo_id INT NOT NULL,
    ip VARCHAR(100) NOT NULL,
    endereco_mac VARCHAR(100) NOT NULL UNIQUE,
    numero_serie VARCHAR(100) NOT NULL,
    status_dispositivo VARCHAR(50) NOT NULL DEFAULT 'ativo',
    criacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_dispositivo_empresa
        FOREIGN KEY (empresa_id)
        REFERENCES empresa_cliente(id_empresa),

    CONSTRAINT fk_dispositivo_modelo
        FOREIGN KEY (modelo_id)
        REFERENCES modelo(id_modelo),

    INDEX fk_dispositivo_empresa_idx (empresa_id),
    INDEX fk_dispositivo_modelo_idx (modelo_id)
);

CREATE TABLE tipo_componente (
    id_tipo INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL UNIQUE,
    unidade_medida VARCHAR(50),
    criacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

#nome não pode ser unique. vai querbar o sentido de ter uma tablea pro tipo do componente. o certo seria ter uma N/N pro componente e pro seu tipo, mas não tem
ALTER TABLE tipo_componente DROP INDEX nome;

CREATE TABLE componente (
    id_componente INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    dispositivo_id INT NOT NULL,
    tipo_id INT,
    nome_identificador VARCHAR(250) NOT NULL,
    capacidade DECIMAL(10,2),
    limiar_atencao DECIMAL(10,2),
    limiar_alto DECIMAL(10,2),
    limiar_critico DECIMAL(10,2),
    ativo TINYINT(1) NOT NULL DEFAULT TRUE,
    criacao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_componente_dispositivo
        FOREIGN KEY (dispositivo_id)
        REFERENCES dispositivo(id_dispositivo),

    CONSTRAINT fk_componente_tipo
        FOREIGN KEY (tipo_id)
        REFERENCES tipo_componente(id_tipo),

    INDEX fk_componente_dispositivo_idx (dispositivo_id),
    INDEX fk_componente_tipo_idx (tipo_id)
);


-- -----------------------------------------------------
-- SLA, alertas e indisponibilidade
-- -----------------------------------------------------
CREATE TABLE Contrato_SLA (
    idContrato_SLA INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nivel_SLA VARCHAR(45) NOT NULL,
    limite_resposta VARCHAR(45) NOT NULL,
    status_sla VARCHAR(45) NOT NULL,
    fkEmpresa INT NOT NULL,

    CONSTRAINT fk_contrato_sla_empresa
        FOREIGN KEY (fkEmpresa)
        REFERENCES empresa_cliente(id_empresa),

    INDEX fk_contrato_sla_empresa_idx (fkEmpresa)
);

CREATE TABLE Alerta (
    idAlerta INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    registrado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    nivel_alerta VARCHAR(45) NOT NULL,
    fkComponente INT NOT NULL,

    CONSTRAINT fk_alerta_componente
        FOREIGN KEY (fkComponente)
        REFERENCES componente(id_componente),

    INDEX fk_alerta_componente_idx (fkComponente)
);

CREATE TABLE indisponibilidade (
    idindisponibilidade INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    inicio_indisp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fim_indisp TIMESTAMP NULL DEFAULT NULL,
    fk_dispositivo INT NOT NULL,

    CONSTRAINT fk_indisponibilidade_dispositivo
        FOREIGN KEY (fk_dispositivo)
        REFERENCES dispositivo(id_dispositivo),

    INDEX fk_indisponibilidade_dispositivo_idx (fk_dispositivo)
);

-- =====================================================
-- ARGOS - dados de exemplo (escopo SLA)
-- Rode DEPOIS do script_tabelas_sla.sql, uma única vez
-- (as tabelas são recriadas pelo outro script, então para repetir rode os dois em ordem)
-- =====================================================

USE argos_db;

INSERT INTO empresa_fornecedora (
    nome_fantasia,
    cnpj
) VALUES (
    'Cisco Systems',
    '67.670.067/0001-10'
);


INSERT INTO empresa_cliente (
    nome_fantasia,
    cnpj
) VALUES
(
    'Tech Solutions Brasil',
    '12.345.678/0001-90'
),
(
    'Nexus Telecom',
    '23.456.789/0001-81'
),
(
    'DataCorp Tecnologia',
    '34.567.890/0001-72'
),
(
    'Global Networks',
    '45.678.901/0001-63'
);


INSERT INTO categoria (
    nome
) VALUES
('Switch'),
('Firewall'),
('Router');


INSERT INTO modelo (
    categoria_id,
    nome_modelo,
    sku
) VALUES
(
    1,
    'Cisco Nexus 9300',
    'N9K-C93180YC-EX'
),
(
    1,
    'Cisco Catalyst 9300',
    'C9300-48P'
),
(
    2,
    'Cisco Firepower 1010',
    'FPR1010-NGFW-K9'
),
(
    3,
    'Cisco ISR 4331',
    'ISR4331/K9'
);


-- empresa_cliente - ID 1
INSERT INTO dispositivo (
    empresa_id,
    modelo_id,
    ip,
    endereco_mac,
    numero_serie,
    status_dispositivo
) VALUES
(
    1,
    1,
    '192.168.1.10',
    '00:1A:2B:3C:4D:10',
    'SN-CSCO-SW01',
    'ativo'
),
(
    1,
    2,
    '192.168.1.11',
    '00:1A:2B:3C:4D:11',
    'SN-CSCO-SW02',
    'ativo'
);


-- empresa_cliente - ID 2
INSERT INTO dispositivo (
    empresa_id,
    modelo_id,
    ip,
    endereco_mac,
    numero_serie,
    status_dispositivo
) VALUES
(
    2,
    3,
    '192.168.2.1',
    '00:1A:2B:3C:4D:20',
    'SN-CSCO-FW01',
    'ativo'
),
(
    2,
    4,
    '10.0.0.1',
    '00:1A:2B:3C:4D:30',
    'SN-CSCO-RT01',
    'ativo'
);


-- empresa_cliente - ID 3
INSERT INTO dispositivo (
    empresa_id,
    modelo_id,
    ip,
    endereco_mac,
    numero_serie,
    status_dispositivo
) VALUES
(
    3,
    2,
    '192.168.3.10',
    '00:1A:2B:3C:4D:40',
    'SN-CSCO-SW03',
    'ativo'
),
(
    3,
    3,
    '192.168.3.1',
    '00:1A:2B:3C:4D:50',
    'SN-CSCO-FW02',
    'alerta'
);


-- empresa_cliente - ID 4
INSERT INTO dispositivo (
    empresa_id,
    modelo_id,
    ip,
    endereco_mac,
    numero_serie,
    status_dispositivo
) VALUES
(
    4,
    1,
    '192.168.4.10',
    '00:1A:2B:3C:4D:60',
    'SN-CSCO-SW04',
    'ativo'
),
(
    4,
    4,
    '10.0.4.1',
    '00:1A:2B:3C:4D:70',
    'SN-CSCO-RT02',
    'manutencao'
);


INSERT INTO tipo_componente (
    nome,
    unidade_medida
) VALUES
('CPU', '%'),
('Rede', 'Mbps'),
('RAM', 'GB'),
('Disco', 'GB');



-- =====================================================
-- Tech Solutions
-- Nexus 9300
-- dispositivo = 1
-- =====================================================

INSERT INTO componente (
    dispositivo_id,
    tipo_id,
    nome_identificador,
    capacidade,
    limiar_atencao,
    limiar_alto,
    limiar_critico
) VALUES
(
    1,
    1,
    'CPU Core 0',
    100.00,
    70.00,
    80.00,
    90.00
),
(
    1,
    3,
    'DRAM System Memory',
    8.00,
    70.00,
    80.00,
    90.00
),
(
    1,
    4,
    'Flash Internal Storage',
    16.00,
    70.00,
    85.00,
    95.00
),
(
    1,
    2,
    'Interface GigabitEthernet1/0/1',
    1000.00,
    700.00,
    850.00,
    950.00
);


-- =====================================================
-- Tech Solutions
-- Catalyst 9300
-- dispositivo = 2
-- =====================================================

INSERT INTO componente (
    dispositivo_id,
    tipo_id,
    nome_identificador,
    capacidade,
    limiar_atencao,
    limiar_alto,
    limiar_critico
) VALUES
(
    2,
    1,
    'CPU Main Processor',
    100.00,
    70.00,
    80.00,
    90.00
),
(
    2,
    3,
    'System Memory',
    8.00,
    70.00,
    85.00,
    95.00
),
(
    2,
    4,
    'Flash Storage',
    16.00,
    75.00,
    85.00,
    95.00
);


-- =====================================================
-- Nexus Telecom
-- Firepower 1010
-- dispositivo = 3
-- =====================================================

INSERT INTO componente (
    dispositivo_id,
    tipo_id,
    nome_identificador,
    capacidade,
    limiar_atencao,
    limiar_alto,
    limiar_critico
) VALUES
(
    3,
    1,
    'CPU Control Plane',
    100.00,
    70.00,
    80.00,
    90.00
),
(
    3,
    1,
    'CPU Data Plane',
    100.00,
    75.00,
    85.00,
    95.00
),
(
    3,
    3,
    'RAM System Memory',
    8.00,
    75.00,
    85.00,
    95.00
),
(
    3,
    4,
    'SSD Storage',
    200.00,
    70.00,
    80.00,
    90.00
);


-- =====================================================
-- Nexus Telecom
-- ISR 4331
-- dispositivo = 4
-- =====================================================

INSERT INTO componente (
    dispositivo_id,
    tipo_id,
    nome_identificador,
    capacidade,
    limiar_atencao,
    limiar_alto,
    limiar_critico
) VALUES
(
    4,
    1,
    'CPU IOS-XE Control Processor',
    100.00,
    75.00,
    85.00,
    90.00
),
(
    4,
    3,
    'System Memory',
    4.00,
    70.00,
    80.00,
    90.00
),
(
    4,
    2,
    'Interface GigabitEthernet0/0/0 (WAN)',
    1000.00,
    700.00,
    850.00,
    950.00
);


-- =====================================================
-- DataCorp
-- Catalyst 9300
-- dispositivo = 5
-- =====================================================

INSERT INTO componente (
    dispositivo_id,
    tipo_id,
    nome_identificador,
    capacidade,
    limiar_atencao,
    limiar_alto,
    limiar_critico
) VALUES
(
    5,
    1,
    'CPU Main Processor',
    100.00,
    70.00,
    80.00,
    90.00
),
(
    5,
    3,
    'System Memory',
    8.00,
    70.00,
    85.00,
    95.00
),
(
    5,
    4,
    'Flash Storage',
    16.00,
    75.00,
    85.00,
    95.00
);


-- =====================================================
-- DataCorp
-- Firepower 1010
-- dispositivo = 6
-- =====================================================

INSERT INTO componente (
    dispositivo_id,
    tipo_id,
    nome_identificador,
    capacidade,
    limiar_atencao,
    limiar_alto,
    limiar_critico
) VALUES
(
    6,
    1,
    'CPU Control Plane',
    100.00,
    70.00,
    80.00,
    90.00
),
(
    6,
    3,
    'RAM System Memory',
    8.00,
    75.00,
    85.00,
    95.00
),
(
    6,
    4,
    'SSD Storage',
    200.00,
    70.00,
    80.00,
    90.00
);


-- =====================================================
-- Global Networks
-- Nexus 9300
-- dispositivo = 7
-- =====================================================

INSERT INTO componente (
    dispositivo_id,
    tipo_id,
    nome_identificador,
    capacidade,
    limiar_atencao,
    limiar_alto,
    limiar_critico
) VALUES
(
    7,
    1,
    'CPU Core 0',
    100.00,
    70.00,
    80.00,
    90.00
),
(
    7,
    3,
    'DRAM System Memory',
    16.00,
    70.00,
    80.00,
    90.00
),
(
    7,
    2,
    'Interface GigabitEthernet1/0/1',
    1000.00,
    700.00,
    850.00,
    950.00
);


-- =====================================================
-- Global Networks
-- ISR 4331
-- dispositivo = 8
-- =====================================================

INSERT INTO componente (
    dispositivo_id,
    tipo_id,
    nome_identificador,
    capacidade,
    limiar_atencao,
    limiar_alto,
    limiar_critico
) VALUES
(
    8,
    1,
    'CPU IOS-XE Control Processor',
    100.00,
    75.00,
    85.00,
    90.00
),
(
    8,
    3,
    'System Memory',
    4.00,
    70.00,
    80.00,
    90.00
),
(
    8,
    2,
    'Interface GigabitEthernet0/0/0 (WAN)',
    1000.00,
    700.00,
    850.00,
    950.00
);


INSERT INTO Contrato_SLA (
    nivel_SLA,
    limite_resposta,
    status_sla,
    fkEmpresa
) VALUES
(
    'Gold',
    '4 horas',
    'ativo',
    1
),
(
    'Platinum',
    '2 horas',
    'ativo',
    2
),
(
    'Silver',
    '8 horas',
    'ativo',
    3
),
(
    'Gold',
    '4 horas',
    'ativo',
    4
);

INSERT INTO Alerta (
    registrado_em,
    nivel_alerta,
    fkComponente
) VALUES
(
    CURRENT_TIMESTAMP,
    'atencao',
    1
),
(
    CURRENT_TIMESTAMP,
    'critico',
    2
),
(
    CURRENT_TIMESTAMP,
    'atencao',
    5
),
(
    CURRENT_TIMESTAMP,
    'critico',
    8
),
(
    CURRENT_TIMESTAMP,
    'atencao',
    12
),
(
    CURRENT_TIMESTAMP,
    'critico',
    15
),
(
    CURRENT_TIMESTAMP,
    'atencao',
    18
),
(
    CURRENT_TIMESTAMP,
    'critico',
    20
);


-- Indisponibilidade encerrada
INSERT INTO indisponibilidade (
    inicio_indisp,
    fim_indisp,
    fk_dispositivo
) VALUES
(
    DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 3 HOUR),
    DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 2 HOUR),
    1
);


-- Indisponibilidade encerrada
INSERT INTO indisponibilidade (
    inicio_indisp,
    fim_indisp,
    fk_dispositivo
) VALUES
(
    DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 5 HOUR),
    DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 4 HOUR),
    3
);


-- Indisponibilidade ainda em andamento
INSERT INTO indisponibilidade (
    inicio_indisp,
    fim_indisp,
    fk_dispositivo
) VALUES
(
    DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 30 MINUTE),
    NULL,
    6
);


-- Usuários de teste (senha dos dois: argos123)
-- O gerente entra primeiro porque o analista referencia ele em gestor_id
INSERT INTO usuario (id_usuario, gestor_id, nome, email, senha_hash, cargo, ativo, fk_empresa_fornecedora) VALUES
(2, NULL, 'Gerente Argos', 'gerente@argos.com',
 '$2b$10$B510MXo1uJLxE8VSqj6Qv.KwZHoEEUyRIe/H3D.sxKqySoIstsBBi', 'gerente', 1, 1);

INSERT INTO usuario (id_usuario, gestor_id, nome, email, senha_hash, cargo, ativo, fk_empresa_fornecedora) VALUES
(1, 2, 'Analista Argos', 'analista@argos.com',
 '$2b$10$B510MXo1uJLxE8VSqj6Qv.KwZHoEEUyRIe/H3D.sxKqySoIstsBBi', 'analista', 1, 1);

 INSERT INTO usuario_empresa (usuario_id, empresa_id) VALUES (1, 1), (1, 2);

-- ID 1
INSERT INTO usuario_empresa (
    usuario_id,
    empresa_id
) VALUES
(2, 1),
(2, 2),
(2, 3),
(2, 4);