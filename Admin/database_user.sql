CREATE DATABASE if not exists argos_db;

USE argos_db;

CREATE USER 'argos_user'@'%' identified by 'sptech';

GRANT select, insert, update, delete on argos_db.* to 'argos_user'@'%';

flush privileges;