-- =====================================================
-- ARGOS - Carga Completa de DESENVOLVIMENTO / HOMOLOGAÇÃO
-- Execute APÓS o script_tabelas.sql em banco limpo.
-- NÃO utilize em produção: contém empresas, alertas e eventos fictícios.
-- Senha de TODOS os usuários: Admin123*
-- =====================================================

USE argos_db;

-- 1. Empresa fornecedora
INSERT INTO empresa_fornecedora (nome_fantasia, cnpj) VALUES
('Cisco Systems', '67.670.067/0001-10');

-- 2. Usuários (id 1 = super | id 2 = gerente | id 3 = analista)
INSERT INTO usuario (
    gestor_id, nome, email, senha_hash, cargo, fk_empresa_fornecedora
) VALUES
(NULL, 'Administrador',  'admin@argos.com',          '$2b$10$ytUAQCZMn48N/F1kHW6qY./SGTIaTosrPY2JEa3uUoT0vDU6YIvca', 'super',    1);

-- 3. Empresas clientes (id 5 = empresa do dispositivo real de teste)
INSERT INTO empresa_cliente (nome_fantasia, cnpj) VALUES
('Tech Solutions Brasil', '12.345.678/0001-90'),
('Nexus Telecom',         '23.456.789/0001-81'),
('DataCorp Tecnologia',   '34.567.890/0001-72'),
('Global Networks',       '45.678.901/0001-63'),
('Empresa Teste',         '00.000.000/0001-91');

-- Acesso dos usuários às empresas (inclui empresa 5 para super, gerente e analista)
INSERT INTO usuario_empresa (usuario_id, empresa_id) VALUES
(1, 1), (1, 2), (1, 3), (1, 4), (1, 5),
(2, 1), (2, 2), (2, 3), (2, 5),
(3, 1), (3, 2), (3, 5);

-- 4. Catálogo de equipamentos e planos SLA
INSERT INTO categoria (nome) VALUES
('Switch'),
('Firewall'),
('Router');

INSERT INTO modelo (categoria_id, nome_modelo, sku, data_ldos) VALUES
(1, 'Cisco Nexus 9300',     'N9K-C93180YC-EX', '2029-10-31'),
(1, 'Cisco Catalyst 9300',  'C9300-48P',       '2030-04-30'),
(2, 'Cisco Firepower 1010', 'FPR1010-NGFW-K9', '2028-11-30'),
(3, 'Cisco ISR 4331',       'ISR4331/K9',      '2028-09-30');

INSERT INTO plano_sla (
    codigo_plano, nome_plano, sigla_plano, disponibilidade,
    prazo_tac, detalhe_tac, prazo_rma, horario_corte,
    cobre_fim_semana, janela_onsite, detalhe_onsite
) VALUES
('SNTC-8X5XNBD', 'Smart Net Total Care 8x5xNBD', '8x5xNBD', 'Horário comercial (seg-sex, 8h às 17h)', 'Até 4 horas',    'Atendimento TAC em horário comercial', 'Próximo dia útil (NBD)', '15:00:00', 0, '8x5xNBD', 'Técnico onsite no próximo dia útil'),
('SNTC-24X7X4',  'Smart Net Total Care 24x7x4',  '24x7x4',  '24 horas por dia, 7 dias por semana',    'Até 1 hora',     'Atendimento TAC prioritário 24x7',     'Até 4 horas',            NULL,       1, '24x7x4',  'Técnico onsite em até 4 horas'),
('SNTC-24X7X2',  'Smart Net Total Care 24x7x2',  '24x7x2',  '24 horas por dia, 7 dias por semana',    'Até 30 minutos', 'Atendimento TAC crítico 24x7',         'Até 2 horas',            NULL,       1, '24x7x2',  'Técnico onsite em até 2 horas');

-- 5. Contratos SLA (ids 1 a 5 correspondem às empresas 1 a 5)
INSERT INTO Contrato_SLA (fkEmpresa, fkPlano, status_sla, data_inicio, data_fim) VALUES
(1, 2, 'ativo', '2026-01-01', '2027-01-01'),
(2, 3, 'ativo', '2026-01-01', '2027-01-01'),
(3, 1, 'ativo', '2026-01-01', '2027-01-01'),
(4, 2, 'ativo', '2026-01-01', '2027-01-01'),
(5, 2, 'ativo', '2026-01-01', '2027-01-01');

-- ids: 1 CPU | 2 Rede | 3 RAM | 4 Disco
INSERT INTO tipo_componente (nome, unidade_medida) VALUES
('CPU',   '%'),
('Rede',  '%'),
('RAM',   '%'),
('Disco', '%');

-- 6. Dispositivos (id 9 = dispositivo real de telemetria S3)
INSERT INTO dispositivo (
    empresa_id, modelo_id, fk_contrato_sla, nome_dispositivo,
    ip, endereco_mac, numero_serie, status_dispositivo
) VALUES
(1, 1, 1, 'SW-TECH-01',   '192.168.1.10',  '00:1A:2B:3C:4D:10', 'SN-CSCO-SW01', 'ativo'),
(1, 2, 1, 'SW-TECH-02',   '192.168.1.11',  '00:1A:2B:3C:4D:11', 'SN-CSCO-SW02', 'ativo'),
(2, 3, 2, 'FW-NEXUS-01',  '192.168.2.1',   '00:1A:2B:3C:4D:20', 'SN-CSCO-FW01', 'ativo'),
(2, 4, 2, 'RT-NEXUS-01',  '10.0.0.1',      '00:1A:2B:3C:4D:30', 'SN-CSCO-RT01', 'ativo'),
(3, 2, 3, 'SW-DATA-01',   '192.168.3.10',  '00:1A:2B:3C:4D:40', 'SN-CSCO-SW03', 'ativo'),
(3, 3, 3, 'FW-DATA-02',   '192.168.3.1',   '00:1A:2B:3C:4D:50', 'SN-CSCO-FW02', 'alerta'),
(4, 1, 4, 'SW-GLOBAL-01', '192.168.4.10',  '00:1A:2B:3C:4D:60', 'SN-CSCO-SW04', 'ativo'),
(4, 4, 4, 'RT-GLOBAL-02', '10.0.4.1',      '00:1A:2B:3C:4D:70', 'SN-CSCO-RT02', 'manutencao'),
(5, 2, 5, 'SN-TESTE-01',  '192.168.0.100', '30:56:0f:06:7a:88', 'SN-TESTE-01',  'ativo');

-- 7. Componentes (ids 1 a 30)
INSERT INTO componente (
    dispositivo_id, tipo_id, nome_identificador,
    capacidade, limiar_atencao, limiar_alto, limiar_critico
) VALUES
-- Dispositivo 1 -> 1 a 4
(1, 1, 'CPU Core 0',                           100.00, 70.00, 80.00, 90.00),
(1, 3, 'DRAM System Memory',                     8.00, 70.00, 80.00, 90.00),
(1, 4, 'Flash Internal Storage',                16.00, 70.00, 85.00, 95.00),
(1, 2, 'Interface GigabitEthernet1/0/1',      1000.00, 15.00, 22.00, 30.00),
-- Dispositivo 2 -> 5 a 7
(2, 1, 'CPU Main Processor',                   100.00, 70.00, 80.00, 90.00),
(2, 3, 'System Memory',                          8.00, 70.00, 85.00, 95.00),
(2, 4, 'Flash Storage',                         16.00, 75.00, 85.00, 95.00),
-- Dispositivo 3 -> 8 a 11
(3, 1, 'CPU Control Plane',                    100.00, 70.00, 80.00, 90.00),
(3, 1, 'CPU Data Plane',                       100.00, 75.00, 85.00, 95.00),
(3, 3, 'RAM System Memory',                      8.00, 75.00, 85.00, 95.00),
(3, 4, 'SSD Storage',                          200.00, 70.00, 80.00, 90.00),
-- Dispositivo 4 -> 12 a 14
(4, 1, 'CPU IOS-XE Control Processor',         100.00, 75.00, 85.00, 90.00),
(4, 3, 'System Memory',                          4.00, 70.00, 80.00, 90.00),
(4, 2, 'Interface GigabitEthernet0/0/0 (WAN)', 1000.00, 15.00, 22.00, 30.00),
-- Dispositivo 5 -> 15 a 17
(5, 1, 'CPU Main Processor',                   100.00, 70.00, 80.00, 90.00),
(5, 3, 'System Memory',                          8.00, 70.00, 85.00, 95.00),
(5, 4, 'Flash Storage',                         16.00, 75.00, 85.00, 95.00),
-- Dispositivo 6 -> 18 a 20
(6, 1, 'CPU Control Plane',                    100.00, 70.00, 80.00, 90.00),
(6, 3, 'RAM System Memory',                      8.00, 75.00, 85.00, 95.00),
(6, 4, 'SSD Storage',                          200.00, 70.00, 80.00, 90.00),
-- Dispositivo 7 -> 21 a 23
(7, 1, 'CPU Core 0',                           100.00, 70.00, 80.00, 90.00),
(7, 3, 'DRAM System Memory',                    16.00, 70.00, 80.00, 90.00),
(7, 2, 'Interface GigabitEthernet1/0/1',      1000.00, 15.00, 22.00, 30.00),
-- Dispositivo 8 -> 24 a 26
(8, 1, 'CPU IOS-XE Control Processor',         100.00, 75.00, 85.00, 90.00),
(8, 3, 'System Memory',                          4.00, 70.00, 80.00, 90.00),
(8, 2, 'Interface GigabitEthernet0/0/0 (WAN)', 1000.00, 15.00, 22.00, 30.00),
-- Dispositivo 9 (Real S3) -> 27 a 30 (limiares operacionais; reduza para 1/3/5 apenas para forçar abertura no Jira)
(9, 1, 'CPU',                                  100.00, 70.00, 80.00, 85.00),
(9, 3, 'Memória RAM',                           16.00, 75.00, 85.00, 90.00),
(9, 4, 'Disco',                                256.00, 75.00, 85.00, 90.00),
(9, 2, 'Rede',                                1000.00, 15.00, 22.00, 30.00);

-- 8. Alertas simulados (dispositivos 1 a 8; dispositivo 9 fica livre para telemetria S3 + Jira)
INSERT INTO alerta (
    registrado_em, nivel_alerta, valor_registrado, unidade_medida, descricao, fkComponente
) VALUES
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 50 MINUTE), 'atencao', 71.40, '%', 'CPU Core 0 acima do limiar de atenção',                    1),
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 45 MINUTE), 'critico', 92.10, '%', 'DRAM System Memory acima do limiar crítico',               2),
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 40 MINUTE), 'alto',    86.00, '%', 'Flash Internal Storage acima do limiar alto',              3),
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 38 MINUTE), 'atencao', 18.50, '%', 'Perda de pacotes acima do limiar de atenção',              4),
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 35 MINUTE), 'atencao', 72.30, '%', 'CPU Main Processor acima do limiar de atenção',            5),
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 30 MINUTE), 'critico', 93.50, '%', 'CPU Control Plane acima do limiar crítico',                8),
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 25 MINUTE), 'atencao', 77.00, '%', 'CPU IOS-XE Control Processor acima do limiar de atenção', 12),
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 20 MINUTE), 'critico', 94.20, '%', 'CPU Main Processor acima do limiar crítico',              15),
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 15 MINUTE), 'atencao', 73.80, '%', 'CPU Control Plane acima do limiar de atenção',            18),
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 10 MINUTE), 'critico', 93.00, '%', 'SSD Storage acima do limiar crítico',                     20),
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 5 MINUTE),  'alto',    82.00, '%', 'System Memory acima do limiar alto',                      25);

-- 9. Indisponibilidades simuladas
INSERT INTO indisponibilidade (inicio_indisp, fim_indisp, fk_dispositivo) VALUES
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 3 HOUR),   DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 2 HOUR),  1),
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 5 HOUR),   DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 4 HOUR),  3),
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 26 HOUR),  DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 25 HOUR), 2),
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 10 HOUR),  DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 8 HOUR),  8),
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 30 MINUTE), NULL,                                         6);