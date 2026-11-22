-- =====================================================
-- ARGOS - Carga Inicial de PRODUÇÃO
-- Execute APÓS o script_tabelas.sql em banco limpo.
-- Senha inicial dos usuários cadastrados: Admin123*
-- =====================================================

USE argos_db;

-- 1. Empresa fornecedora
INSERT INTO empresa_fornecedora (nome_fantasia, cnpj) VALUES
('Cisco Systems', '67.670.067/0001-10');

-- 2. Usuários iniciais (id 1 = super | id 2 = gerente | id 3 = analista)
INSERT INTO usuario (
    gestor_id, nome, email, senha_hash, cargo, fk_empresa_fornecedora
) VALUES
(NULL, 'Administrador',  'admin@argos.com',          '$2b$10$ytUAQCZMn48N/F1kHW6qY./SGTIaTosrPY2JEa3uUoT0vDU6YIvca', 'super',    1);

-- 3. Catálogo de equipamentos e planos SLA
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

-- ids: 1 CPU | 2 Rede | 3 RAM | 4 Disco
INSERT INTO tipo_componente (nome, unidade_medida) VALUES
('CPU',   '%'),
('Rede',  '%'),
('RAM',   '%'),
('Disco', '%');

-- 4. Empresa cliente ativa, vínculo de equipe e contrato SLA
INSERT INTO empresa_cliente (nome_fantasia, cnpj) VALUES
('Empresa Cliente Principal', '00.000.000/0001-91');

INSERT INTO usuario_empresa (usuario_id, empresa_id)
SELECT id_usuario, 1
FROM usuario;

INSERT INTO Contrato_SLA (fkEmpresa, fkPlano, status_sla, data_inicio, data_fim) VALUES
(1, 2, 'ativo', CURDATE(), DATE_ADD(CURDATE(), INTERVAL 1 YEAR));

-- 5. Dispositivo monitorado em produção e seus componentes (limiares operacionais)
INSERT INTO dispositivo (
    empresa_id, modelo_id, fk_contrato_sla, nome_dispositivo,
    ip, endereco_mac, numero_serie, status_dispositivo
) VALUES
(1, 2, 1, 'Switch Core Cisco 01', '192.168.0.100', '30:56:0f:06:7a:88', 'SN-PROD-01', 'ativo');

INSERT INTO componente (
    dispositivo_id, tipo_id, nome_identificador,
    capacidade, limiar_atencao, limiar_alto, limiar_critico
) VALUES
(1, 1, 'CPU',         100.00, 70.00, 80.00, 85.00),
(1, 3, 'Memória RAM',  16.00, 75.00, 85.00, 90.00),
(1, 4, 'Disco',       256.00, 75.00, 85.00, 90.00),
(1, 2, 'Rede',       1000.00, 15.00, 22.00, 30.00);