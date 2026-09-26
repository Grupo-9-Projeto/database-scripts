USE argos_db;

-- Insert empresa ADM - Cisco Systems
INSERT INTO empresa (
    nome_fantasia,
    cnpj,
    empresa_adm
) VALUES (
    'Cisco Systems',
    '67.670.067/0001-10',
    NULL
);


-- Empresas administradas pela Cisco
INSERT INTO empresa (
    nome_fantasia,
    cnpj,
    empresa_adm
) VALUES
(
    'Tech Solutions Brasil',
    '12.345.678/0001-90',
    1
),
(
    'Nexus Telecom',
    '23.456.789/0001-81',
    1
),
(
    'DataCorp Tecnologia',
    '34.567.890/0001-72',
    1
);

INSERT INTO usuario (
    gestor_id,
    nome,
    email,
    senha_hash,
    cargo
) VALUES
(
    NULL,
    'Carlos Silva',
    'carlos.silva@cisco.com',
    'Senha123#',
    'gerente'
),
(
    1,
    'Eduardo Santos',
    'eduardo.santos@cisco.com',
    'Senha123#',
    'analista'
),
(
    1,
    'Mariana Oliveira',
    'mariana.oliveira@cisco.com',
    'Senha123#',
    'analista'
),
(
    1,
    'Rafael Costa',
    'rafael.costa@cisco.com',
    'Senha123#',
    'gerente'
);

INSERT INTO usuario_empresa (
    usuario_id,
    empresa_id
) VALUES
(1, 2),
(1, 3),
(1, 4);

INSERT INTO usuario_empresa (
    usuario_id,
    empresa_id
) VALUES
(2, 2),
(2, 3);

INSERT INTO usuario_empresa (
    usuario_id,
    empresa_id
) VALUES
(3, 2),
(3, 4);

INSERT INTO usuario_empresa (
    usuario_id,
    empresa_id
) VALUES
(4, 3),
(4, 4);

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

INSERT INTO dispositivo (
    empresa_id,
    modelo_id,
    ip,
    endereco_mac,
    numero_serie,
    status
) VALUES
(
    2,
    1,
    '192.168.1.10',
    '00:1A:2B:3C:4D:10',
    'SN-CSCO-SW01',
    'ativo'
),
(
    2,
    2,
    '192.168.1.11',
    '00:1A:2B:3C:4D:11',
    'SN-CSCO-SW02',
    'ativo'
);

INSERT INTO dispositivo (
    empresa_id,
    modelo_id,
    ip,
    endereco_mac,
    numero_serie,
    status
) VALUES
(
    3,
    3,
    '192.168.2.1',
    '00:1A:2B:3C:4D:20',
    'SN-CSCO-FW01',
    'ativo'
),
(
    3,
    4,
    '10.0.0.1',
    '00:1A:2B:3C:4D:30',
    'SN-CSCO-RT01',
    'ativo'
);

INSERT INTO dispositivo (
    empresa_id,
    modelo_id,
    ip,
    endereco_mac,
    numero_serie,
    status
) VALUES
(
    4,
    2,
    '192.168.3.10',
    '00:1A:2B:3C:4D:40',
    'SN-CSCO-SW03',
    'ativo'
),
(
    4,
    3,
    '192.168.3.1',
    '00:1A:2B:3C:4D:50',
    'SN-CSCO-FW02',
    'ativo'
);

INSERT INTO tipo_componente (
    nome,
    unidade_medida
) VALUES
('CPU', '%'),
('Rede', 'Mbps'),
('RAM', 'GB'),
('Disco', 'GB');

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
    2
),
(
    'Platinum',
    '2 horas',
    'ativo',
    3
),
(
    'Silver',
    '8 horas',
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
);



-- Exemplo de indisponibilidade já encerrada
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


-- Outra indisponibilidade encerrada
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
    5
);



-- Empresas e suas administradoras
SELECT
    e.id_empresa,
    e.nome_fantasia AS empresa,
    adm.nome_fantasia AS empresa_administradora
FROM empresa e
LEFT JOIN empresa adm
    ON e.empresa_adm = adm.id_empresa;


-- Usuários e empresas às quais possuem acesso
SELECT
    u.id_usuario,
    u.nome AS usuario,
    u.cargo,
    e.nome_fantasia AS empresa_acessivel
FROM usuario u
JOIN usuario_empresa ue
    ON u.id_usuario = ue.usuario_id
JOIN empresa e
    ON ue.empresa_id = e.id_empresa
ORDER BY u.id_usuario, e.nome_fantasia;


-- Dispositivos por empresa
SELECT
    e.nome_fantasia AS empresa,
    d.id_dispositivo,
    d.ip,
    d.status,
    m.nome_modelo AS modelo
FROM dispositivo d
JOIN empresa e
    ON d.empresa_id = e.id_empresa
JOIN modelo m
    ON d.modelo_id = m.id_modelo;


-- Componentes por dispositivo
SELECT
    e.nome_fantasia AS empresa,
    d.ip,
    m.nome_modelo AS modelo,
    c.nome_identificador AS componente,
    tc.nome AS tipo,
    c.capacidade,
    c.limiar_atencao,
    c.limiar_alto,
    c.limiar_critico
FROM componente c
JOIN dispositivo d
    ON c.dispositivo_id = d.id_dispositivo
JOIN empresa e
    ON d.empresa_id = e.id_empresa
JOIN modelo m
    ON d.modelo_id = m.id_modelo
JOIN tipo_componente tc
    ON c.tipo_id = tc.id_tipo;


-- Alertas
SELECT
    a.idAlerta,
    a.registrado_em,
    a.nivel_alerta,
    c.nome_identificador AS componente,
    d.ip,
    e.nome_fantasia AS empresa
FROM Alerta a
JOIN componente c
    ON a.fkComponente = c.id_componente
JOIN dispositivo d
    ON c.dispositivo_id = d.id_dispositivo
JOIN empresa e
    ON d.empresa_id = e.id_empresa;


-- Indisponibilidades
SELECT
    i.idindisponibilidade,
    e.nome_fantasia AS empresa,
    d.ip,
    i.inicio_indisp,
    i.fim_indisp
FROM indisponibilidade i
JOIN dispositivo d
    ON i.fk_dispositivo = d.id_dispositivo
JOIN empresa e
    ON d.empresa_id = e.id_empresa;