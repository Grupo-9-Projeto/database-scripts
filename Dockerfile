FROM mysql:8.0.37

COPY init.sql /docker-entrypoint-initdb.d/