use argos_db;

CREATE TABLE empresa (
	id_empresa int primary key not null auto_increment,
    nome_fantasia varchar(100) not null,
    cnpj varchar(18) not null unique,
    criacao timestamp not null default current_timestamp
);

CREATE TABLE usuario (
	id_usuario int primary key not null auto_increment,
    empresa_id int not null,
    gestor_id int,
    nome varchar(250) not null,
    email varchar(250) not null unique,
    senha_hash varchar(250),
    cargo enum('administrador','analista','gestor') not null default 'analista',
    ativo boolean not null default false,
    token varchar(100),
    criacao timestamp not null default current_timestamp,
    constraint fk_usuario_empresa foreign key (empresa_id) references empresa(id_empresa),
    constraint fk_usuario_gestor foreign key (gestor_id) references usuario(id_usuario),
    index fk_usuario_empresa_idx (empresa_id),
	index fk_usuario_gestor_idx (gestor_id)
);

CREATE TABLE dispositivo (
	id_dispositivo int primary key not null auto_increment,
    empresa_id int not null,
    hostname varchar(250) not null,
    categoria enum('switch', 'firewall', 'router') not null,
    modelo varchar(250) not null,
    ip varchar(100) not null,
    endereco_mac varchar(100) not null unique,
    numero_serie varchar(100) not null,
    status enum('ativo', 'inativo', 'manutencao', 'alerta') not null default 'ativo',
	criacao timestamp not null default current_timestamp,
    index fk_dispositivo_empresa_idx (empresa_id),
    constraint fk_dispositivo_empresa foreign key (empresa_id) references empresa(id_empresa)
);

CREATE TABLE usuario_dispositivo(
	usuario_id int not null,
    dispositivo_id int not null,
	criacao timestamp not null default current_timestamp,
    primary key(usuario_id, dispositivo_id),
    index fk_usuario_dispositivo_dispositivo_idx (dispositivo_id),
    constraint fk_usuario_dispositivo_usuario foreign key (usuario_id) references usuario(id_usuario),
    constraint fk_usuario_dispositivo_dispositivo foreign key (dispositivo_id) references dispositivo(id_dispositivo)
);

CREATE TABLE componente(
	id_componente int primary key not null auto_increment,
    dispositivo_id int not null,
    tipo enum('cpu', 'memoria', 'disco', 'rede') not null,
    nome_identificador varchar(250) not null,
    capacidade decimal(10,2),
    unidade_medida varchar(20),
    limiar_aviso decimal(10,2),
    limiar_critico decimal(10,2),
    ativo boolean not null default true,
    criacao timestamp not null default current_timestamp,
    index fk_componente_dispositivo_idx (dispositivo_id),
    constraint fk_componente_dispositivo foreign key (dispositivo_id) references dispositivo(id_dispositivo)
);

-- CREATE TABLE metrica(
-- 	id_metrica bigint primary key not null auto_increment,
--     componente_id int not null,
--     valor decimal(10,2),
-- 	data_captura timestamp not null default current_timestamp,
--     index componente_data_idx (componente_id, data_captura desc),
--     constraint fk_metrica_componente foreign key (componente_id) references componente(id_componente)
-- );

-- CREATE TABLE alerta(
-- 	id_alerta int primary key not null auto_increment,
--     componente_id int not null,
--     mensagem varchar(500) not null,
--     nivel enum('informacao', 'aviso', 'critico'),
--     valor decimal(10,2) not null,
--     limiar_momento decimal(10,2) not null,
--     notificado boolean not null default false,
-- 	criacao timestamp not null default current_timestamp,
--     index fk_alerta_componente_idx (componente_id),
--     index alerta_idx (criacao),
--     constraint fk_alerta_componente foreign key (componente_id) references componente(id_componente)
-- );