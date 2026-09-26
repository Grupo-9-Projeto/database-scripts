USE argos_db;

INSERT INTO empresa (nome_fantasia, cnpj) VALUES 
('Cisco Systems', '67.670.067/0001-10');

INSERT INTO categoria (nome) VALUES 
('Switch'),
('Firewall'),
('Router');

INSERT INTO modelo ( categoria_id, nome_modelo, sku) VALUES 
(1, 'Cisco Nexus 9300', 'N9K-C93180YC-EX'),
(1, 'Cisco Catalyst 9300', 'C9300-48P'),
(2, 'Cisco Firepower 1010', 'FPR1010-NGFW-K9'),
(3, 'Cisco ISR 4331', 'ISR4331/K9');


-- adicione o seu mac no insert da linha 1
INSERT INTO dispositivo (empresa_id, modelo_id, ip, endereco_mac, numero_serie, status_dispositivo) VALUES 
(1,  1, '192.168.1.10', 'xx:xx:xx:xx:xx:xx', 'SN-CSCO-SW01', 'ativo'),
(1,  1, '192.168.1.11', '00:1A:2B:3C:4D:11', 'SN-CSCO-SW02', 'ativo'),
(1,  3, '192.168.1.1',  '00:1A:2B:3C:4D:20', 'SN-CSCO-FW01', 'ativo'),
(1,   4, '10.0.0.1',  '00:1A:2B:3C:4D:30', 'SN-CSCO-RT01', 'ativo');


INSERT INTO tipo_componente (nome, unidade_medida) VALUES 
('CPU', '%'),
('Rede', 'Mbps'),
('RAM', 'GB'),
('Disco', 'GB');

-- switch
INSERT INTO componente (dispositivo_id, tipo_id, nome_identificador, capacidade, limiar_aviso, limiar_critico) VALUES
(1, 1, 'CPU Core 0', 100.00, 70.00, 85.00),
(1, 3, 'DRAM System Memory', 8.00, 75.00, 90.00),
(1, 4, 'Flash Internal Storage', 16.00, 80.00, 95.00),
(1, 2, 'Interface GigabitEthernet1/0/1', 1000.00, 800.00, 950.00);

-- firewall 
INSERT INTO componente (dispositivo_id, tipo_id, nome_identificador, capacidade, limiar_aviso, limiar_critico) VALUES
(3, 1, 'CPU Control Plane', 100.00, 70.00, 85.00),
(3, 1, 'CPU Data Plane', 100.00, 80.00, 95.00),
(3, 3, 'RAM System Memory', 8.00, 85.00, 95.00),
(3, 4, 'SSD Storage', 200.00, 80.00, 90.00);

-- router
INSERT INTO componente (dispositivo_id, tipo_id, nome_identificador, capacidade, limiar_aviso, limiar_critico) VALUES
(4, 1, 'CPU IOS-XE Control Processor', 100.00, 75.00, 90.00),
(4, 3, 'System Memory', 4.00, 80.00, 90.00),
(4, 2, 'Interface GigabitEthernet0/0/0 (WAN)', 1000.00, 800.00, 950.00);

select * from empresa;

INSERT INTO usuario (empresa_id, nome, email, senha_hash, cargo) VALUES
(1, "adm", "adm@cisco.com", "Senha123#", "gerente");
select * from usuario;
delete from usuario where nome = "adm";