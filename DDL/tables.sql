create database argos_db;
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
    nome varchar(250),
    email varchar(250) not null unique,
    senha_hash varchar(250),
    cargo varchar(200) default 'analista',
    ativo boolean not null default true,
    token varchar(100),
    criacao timestamp not null default current_timestamp,
    constraint fk_usuario_empresa foreign key (empresa_id) references empresa(id_empresa),
    constraint fk_usuario_gestor foreign key (gestor_id) references usuario(id_usuario),
    index fk_usuario_empresa_idx (empresa_id),
	index fk_usuario_gestor_idx (gestor_id)
);

CREATE TABLE categoria (
	id_categoria int primary key not null auto_increment,
    nome varchar(250) not null unique,
    criacao timestamp not null default current_timestamp
);

create table modelo (
	id_modelo int not null auto_increment,
	categoria_id int not null,
    nome_modelo varchar(120) not null unique,
    sku varchar(100) unique,
    criacao timestamp not null default current_timestamp,
    primary key (id_modelo),
	constraint fk_modelo_categoria foreign key (categoria_id) references categoria (id_categoria)
);


CREATE TABLE dispositivo (
	id_dispositivo int primary key not null auto_increment,
    empresa_id int not null,
    modelo_id int not null,
    ip varchar(100) not null,
    endereco_mac varchar(100) not null unique,
    numero_serie varchar(100) not null,
    status_dispositivo varchar(150) check (status_dispositivo in ('ativo', 'inativo', 'manutencao', 'alerta')) not null default 'ativo',
	criacao timestamp not null default current_timestamp,
    index fk_dispositivo_empresa_idx (empresa_id),
    constraint fk_dispositivo_empresa foreign key (empresa_id) references empresa(id_empresa),
    constraint fk_dispositivo_modelo foreign key (modelo_id) references modelo(id_modelo)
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

CREATE TABLE tipo_componente(
	id_tipo int primary key not null auto_increment,
    nome varchar(100) not null unique,
    unidade_medida varchar(50),
    criacao timestamp not null default current_timestamp
);

CREATE TABLE componente(
	id_componente int primary key not null auto_increment,
    dispositivo_id int not null,
    -- cpu rede ram disco
    tipo_id int,
    nome_identificador varchar(250) not null,
    capacidade decimal(10,2),
    limiar_aviso decimal(10,2),
    limiar_critico decimal(10,2),
    ativo boolean not null default true,
    criacao timestamp not null default current_timestamp,
    index fk_componente_dispositivo_idx (dispositivo_id),
    constraint fk_componente_dispositivo foreign key (dispositivo_id) references dispositivo(id_dispositivo),
    constraint fk_componente_tipo foreign key (tipo_id) references tipo_componente(id_tipo)
);