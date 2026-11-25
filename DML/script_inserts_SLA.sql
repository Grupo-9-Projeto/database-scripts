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
    'Cisco Firepow+er 1010',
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
    '192.168.2.1',+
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

SELECT * FROM empresa_cliente;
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


-- Empresas clientes
SELECT *
FROM empresa_cliente;


-- Empresa fornecedora
SELECT *
FROM empresa_fornecedora;


-- Usuários e empresa fornecedora
SELECT
    u.id_usuario,
    u.nome,
    u.email,
    u.cargo,
    ef.nome_fantasia AS empresa_fornecedora
FROM usuario u
JOIN empresa_fornecedora ef
    ON u.fk_empresa_fornecedora = ef.id_empresa_fornecedora;


-- Usuários e empresas às quais possuem acesso
SELECT
    u.nome AS usuario,
    ec.nome_fantasia AS empresa_cliente
FROM usuario u
JOIN usuario_empresa ue
    ON u.id_usuario = ue.usuario_id
JOIN empresa_cliente ec
    ON ue.empresa_id = ec.id_empresa
ORDER BY u.nome, ec.nome_fantasia;


-- Dispositivos por empresa
SELECT
    ec.nome_fantasia AS empresa_cliente,
    d.ip,
    d.status_dispositivo,
    m.nome_modelo
FROM dispositivo d
JOIN empresa_cliente ec
    ON d.empresa_id = ec.id_empresa
JOIN modelo m
    ON d.modelo_id = m.id_modelo;


-- Alertas
SELECT
    a.idAlerta,
    a.registrado_em,
    a.nivel_alerta,
    ec.nome_fantasia AS empresa_cliente,
    d.ip,
    c.nome_identificador AS componente
FROM Alerta a
JOIN componente c
    ON a.fkComponente = c.id_componente
JOIN dispositivo d
    ON c.dispositivo_id = d.id_dispositivo
JOIN empresa_cliente ec
    ON d.empresa_id = ec.id_empresa;


-- Indisponibilidades
SELECT
    i.idindisponibilidade,
    ec.nome_fantasia AS empresa_cliente,
    d.ip,
    i.inicio_indisp,
    i.fim_indisp
FROM indisponibilidade i
JOIN dispositivo d
    ON i.fk_dispositivo = d.id_dispositivo
JOIN empresa_cliente ec
    ON d.empresa_id = ec.id_empresa;
    
    


-- ID 1
INSERT INTO usuario_empresa (
    usuario_id,
    empresa_id
) VALUES
(6, 1),
(6, 2),
(6, 3),
(6, 4);

select * from usuario;
select * from empresa_fornecedora;
UPDATE usuario SET ativo = 1 WHERE id_usuario = 3;
SELECT * FROM tipo_componente;

INSERT INTO usuario (id_usuario, gestor_id, nome, email, senha_hash, cargo, ativo, fk_empresa_fornecedora) VALUES
(7, 6, 'Junin da Silva', 'junin.silva@argos.com', 'hash_senha_padrao', 'analista', 1, 1),
(8, 6, 'Isabella Albuquerque', 'isabella.albuquerque@argos.com', 'hash_senha_padrao', 'analista', 1, 1),
(9, 6, 'Pedro', 'pedro@argos.com', 'hash_senha_padrao', 'analista', 1, 1),
(10, 6, 'Lara Pereira', 'lara.pereira@argos.com', 'hash_senha_padrao', 'analista', 1, 1),
(11, 6, 'Cláudio Lopes', 'claudio.lopes@argos.com', 'hash_senha_padrao', 'analista', 1, 1),
(12, 6, 'Mariana Costa', 'mariana.costa@argos.com', 'hash_senha_padrao', 'analista', 1, 1),
(13, 6, 'Carlos Eduardo', 'carlos.eduardo@argos.com', 'hash_senha_padrao', 'analista', 0, 1),
(14, 6, 'Beatriz Oliveira', 'beatriz.oliveira@argos.com', 'hash_senha_padrao', 'analista', 1, 1),
(15, 6, 'Gabriel Santos', 'gabriel.santos@argos.com', 'hash_senha_padrao', 'analista', 1, 1),
(16, 6, 'Fernanda Lima', 'fernanda.lima@argos.com', 'hash_senha_padrao', 'analista', 0, 1),
(17, 6, 'Rafael Alves', 'rafael.alves@argos.com', 'hash_senha_padrao', 'analista', 1, 1);

delete from usuario where id_usuario = 11;

##SELECT id, nome, email, FROM usuario WHERE id_usuario = 1 ;

USE argos_db;
SELECT * FROM usuario;


SELECT us.id_usuario ,ec.nome_fantasia AS nome_empresa, COUNT(di.id_dispositivo) AS dispositivos_monitorados, 
																								SUM(CASE WHEN al.nivel_alerta = "critico" THEN 1 ELSE 0 END) AS alerta_critico,
                                                                                                SUM(CASE WHEN al.nivel_alerta = "atencao" THEN 1 ELSE 0 END) AS alerta_atencao,
                                                                                                SUM(CASE WHEN al.nivel_alerta = "saudavel" THEN 1 ELSE 0 END) AS alerta_saudavel
FROM usuario AS us 
INNER JOIN usuario_empresa AS ue ON us.id_usuario = ue.usuario_id
INNER JOIN empresa_cliente AS ec ON ue.empresa_id = ec.id_empresa
INNER JOIN dispositivo AS di ON ec.id_empresa = di.empresa_id
INNER JOIN componente AS co ON di.id_dispositivo = co.dispositivo_id
INNER JOIN alerta AS al ON co.id_componente = al.fkComponente
WHERE id_usuario = 2
GROUP BY us.id_usuario,ec.nome_fantasia
ORDER BY us.id_usuario;



SELECT ec.nome_fantasia, di.endereco_mac AS endereco_mac, ca.nome AS categoria, di.status_dispositivo AS status, COUNT(
																														 WHEN al.nivel_alerta = 'critico' THEN al.idAlerta
) AS alertas_criticos FROM usuario AS us 
INNER JOIN usuario_empresa AS ue ON us.id_usuario = ue.usuario_id
INNER JOIN empresa_cliente AS ec ON ue.empresa_id = ec.id_empresa
INNER JOIN dispositivo AS di ON ec.id_empresa = di.empresa_id
INNER JOIN componente AS co ON di.id_dispositivo = co.dispositivo_id
INNER JOIN alerta AS al ON co.id_componente = al.fkComponente
INNER JOIN modelo AS mo ON mo.categoria_id = di.id_dispositivo
INNER JOIN categoria AS ca ON mo.id_modelo = ca.id_categoria
WHERE us.id_usuario = 2
GROUP BY di.numero_serie, ca.nome
ORDER BY alertas_criticos DESC;
