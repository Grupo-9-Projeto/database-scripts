-- =====================================================
-- ARGOS - dados de exemplo (escopo SLA)
-- Rode DEPOIS do script_tabelas_sla.sql, uma única vez
-- (as tabelas são recriadas pelo outro script, então para repetir rode os dois em ordem)
-- =====================================================

USE argos_db;

IINSERT INTO empresa_fornecedora (nome_fantasia, cnpj) 
VALUES ('Cisco Systems', '67.670.067/0001-10');

INSERT INTO empresa_cliente (nome_fantasia, cnpj) VALUES
('Tech Solutions Brasil', '12.345.678/0001-90'),
('Nexus Telecom', '23.456.789/0001-81'),
('DataCorp Tecnologia', '34.567.890/0001-72'),
('Global Networks', '45.678.901/0001-63');

INSERT INTO categoria (nome) VALUES
('Switch'), ('Firewall'), ('Router');

INSERT INTO modelo (categoria_id, nome_modelo, sku, data_ldos) VALUES
(1, 'Cisco Nexus 9300', 'N9K-C93180YC-EX', '2029-12-31'),
(1, 'Cisco Catalyst 9300', 'C9300-48P', '2028-10-31'),
(2, 'Cisco Firepower 1010', 'FPR1010-NGFW-K9', '2026-12-15'),
(3, 'Cisco ISR 4331', 'ISR4331/K9', '2025-12-31');

INSERT INTO plano_sla (
    codigo_plano, nome_plano, sigla_plano, disponibilidade,
    prazo_tac, detalhe_tac, prazo_rma, horario_corte, cobre_fim_semana,
    janela_onsite, detalhe_onsite
) VALUES
('24x7x2', 'Smart Net Total Care 24x7x2', '2HR', '24h / 7 dias (inclui feriados)',
 'Até 1 hora', 'Sev 1–2: 24/7 · Sev 3–4: comercial', '2 horas', NULL, 1,
 '24/7', 'Agendamento a qualquer hora'),

('24x7x4', 'Smart Net Total Care 24x7x4', '4HR', '24h / 7 dias (inclui feriados)',
 'Até 1 hora', 'Sev 1–2: 24/7 · Sev 3–4: comercial', '4 horas', NULL, 1,
 '24/7', 'Agendamento a qualquer hora'),

('8x5x4', 'Smart Net Total Care 8x5x4', '4HR Comercial', 'Dias úteis, horário comercial (sem feriados)',
 'Até 1 hora', 'Sev 1–2: 24/7 · Sev 3–4: comercial', '4 horas', '13:00:00', 0,
 'Comercial', 'Dias úteis · corte às 13:00'),

('8x7xNCD', 'Smart Net Total Care 8x7xNCD', 'NCD', '7 dias/semana, 09:00 às 17:00 (inclui feriados)',
 'Até 1 hora', 'Sev 1–2: 24/7 · Sev 3–4: comercial', 'Próx. dia', '15:00:00', 1,
 '09h – 17h', 'Dia seguinte à entrega da peça'),

('8x5xNBD', 'Smart Net Total Care 8x5xNBD', 'NBD', 'Dias úteis, 09:00 às 17:00 (sem feriados)',
 'Até 1 hora', 'Sev 1–2: 24/7 · Sev 3–4: comercial', 'Próx. dia útil', '15:00:00', 0,
 '09h – 17h', 'Próx. dia útil após a peça'),

('8x5xSNBD', 'Smart Net Total Care 8x5xSNBD', 'SNBD', 'Dias úteis, horário comercial (sem feriados)',
 'Até 1 hora', 'Sev 1–2: 24/7 · Sev 3–4: comercial', 'Próx. dia útil', '15:00:00', 0,
 'Não incluso', 'Somente envio da peça');

INSERT INTO Contrato_SLA (fkEmpresa, fkPlano, status_sla, data_inicio, data_fim) VALUES
(1, 3, 'ativo', '2026-01-01', '2027-01-01'),
(2, 2, 'ativo', '2026-01-01', '2027-01-01'),
(3, 5, 'ativo', '2026-01-01', '2027-01-01'),
(4, 1, 'ativo', '2026-01-01', '2027-01-01');

INSERT INTO dispositivo (empresa_id, modelo_id, fk_contrato_sla, nome_dispositivo, ip, endereco_mac, numero_serie, status_dispositivo) VALUES
(1, 1, 1, 'SW-CORE-01', '192.168.1.10', '00:1A:2B:3C:4D:10', 'SN-CSCO-SW01', 'ativo'),
(1, 2, NULL, 'SW-EDGE-02', '192.168.1.11', '00:1A:2B:3C:4D:11', 'SN-CSCO-SW02', 'ativo'),
(2, 3, 2, 'FW-MATRIZ-01', '192.168.2.1', '00:1A:2B:3C:4D:20', 'SN-CSCO-FW01', 'ativo'),
(2, 4, 2, 'RT-CORE-01', '10.0.0.1', '00:1A:2B:3C:4D:30', 'SN-CSCO-RT01', 'ativo'),
(3, 2, 3, 'SW-ACCESS-03', '192.168.3.10', '00:1A:2B:3C:4D:40', 'SN-CSCO-SW03', 'ativo'),
(3, 3, 3, 'FW-EDGE-02', '192.168.3.1', '00:1A:2B:3C:4D:50', 'SN-CSCO-FW02', 'alerta'),
(4, 1, 4, 'SW-DC-04', '192.168.4.10', '00:1A:2B:3C:4D:60', 'SN-CSCO-SW04', 'ativo'),
(4, 4, 4, 'RT-FILIAL-02', '10.0.4.1', '00:1A:2B:3C:4D:70', 'SN-CSCO-RT02', 'manutencao');

INSERT INTO tipo_componente (nome, unidade_medida) VALUES
('CPU', '%'),
('Rede', 'Mbps'),
('RAM', 'GB'),
('Disco', 'GB');

INSERT INTO componente (dispositivo_id, tipo_id, nome_identificador, capacidade, limiar_atencao, limiar_alto, limiar_critico) VALUES
(1, 1, 'CPU Core 0', 100.00, 70.00, 80.00, 90.00),
(1, 3, 'DRAM System Memory', 8.00, 70.00, 80.00, 90.00),
(1, 4, 'Flash Internal Storage', 16.00, 70.00, 85.00, 95.00),
(1, 2, 'Interface GigabitEthernet1/0/1', 1000.00, 700.00, 850.00, 950.00),
(2, 1, 'CPU Main Processor', 100.00, 70.00, 80.00, 90.00),
(2, 3, 'System Memory', 8.00, 70.00, 85.00, 95.00),
(2, 4, 'Flash Storage', 16.00, 75.00, 85.00, 95.00),
(3, 1, 'CPU Control Plane', 100.00, 70.00, 80.00, 90.00),
(3, 1, 'CPU Data Plane', 100.00, 75.00, 85.00, 95.00),
(3, 3, 'RAM System Memory', 8.00, 75.00, 85.00, 95.00),
(3, 4, 'SSD Storage', 200.00, 70.00, 80.00, 90.00),
(4, 1, 'CPU IOS-XE Control Processor', 100.00, 75.00, 85.00, 90.00),
(4, 3, 'System Memory', 4.00, 70.00, 80.00, 90.00),
(4, 2, 'Interface GigabitEthernet0/0/0 (WAN)', 1000.00, 700.00, 850.00, 950.00),
(5, 1, 'CPU Main Processor', 100.00, 70.00, 80.00, 90.00),
(5, 3, 'System Memory', 8.00, 70.00, 85.00, 95.00),
(5, 4, 'Flash Storage', 16.00, 75.00, 85.00, 95.00),
(6, 1, 'CPU Control Plane', 100.00, 70.00, 80.00, 90.00),
(6, 3, 'RAM System Memory', 8.00, 75.00, 85.00, 95.00),
(6, 4, 'SSD Storage', 200.00, 70.00, 80.00, 90.00),
(7, 1, 'CPU Core 0', 100.00, 70.00, 80.00, 90.00),
(7, 3, 'DRAM System Memory', 16.00, 70.00, 80.00, 90.00),
(7, 2, 'Interface GigabitEthernet1/0/1', 1000.00, 700.00, 850.00, 950.00),
(8, 1, 'CPU IOS-XE Control Processor', 100.00, 75.00, 85.00, 90.00),
(8, 3, 'System Memory', 4.00, 70.00, 80.00, 90.00),
(8, 2, 'Interface GigabitEthernet0/0/0 (WAN)', 1000.00, 700.00, 850.00, 950.00);

INSERT INTO Alerta (registrado_em, nivel_alerta, fkComponente) VALUES
(CURRENT_TIMESTAMP, 'atencao', 1),
(CURRENT_TIMESTAMP, 'critico', 2),
(CURRENT_TIMESTAMP, 'atencao', 5),
(CURRENT_TIMESTAMP, 'critico', 8),
(CURRENT_TIMESTAMP, 'atencao', 12),
(CURRENT_TIMESTAMP, 'critico', 15),
(CURRENT_TIMESTAMP, 'atencao', 18),
(CURRENT_TIMESTAMP, 'critico', 20);

INSERT INTO indisponibilidade (inicio_indisp, fim_indisp, fk_dispositivo) VALUES
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 3 HOUR), DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 2 HOUR), 1),
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 5 HOUR), DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 4 HOUR), 3),
(DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 30 MINUTE), NULL, 6);
