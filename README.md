# Database Scripts

Repositório com os scripts de banco de dados (MySQL) do projeto **Argos**, plataforma de monitoramento de dispositivos de rede com controle de **SLA**, alertas e indisponibilidade.

Aqui ficam a modelagem, a criação das tabelas (DDL), os dados de exemplo (DML) e a configuração para subir o banco em **Docker**. Todos os outros repositórios do projeto se conectam a este banco.

---

## Sumário

- [Estrutura do repositório](#estrutura-do-repositório)
- [Pré-requisitos](#pré-requisitos)
- [Subindo o banco com Docker (recomendado)](#subindo-o-banco-com-docker-recomendado)
- [Subindo o banco manualmente (sem Docker)](#subindo-o-banco-manualmente-sem-docker)
- [Conectando as aplicações ao banco](#conectando-as-aplicações-ao-banco)
- [Modelo de dados](#modelo-de-dados)
- [Dados de exemplo](#dados-de-exemplo)
- [Problemas comuns](#problemas-comuns)
- [Convenções](#convenções)
- [Repositórios relacionados](#repositórios-relacionados)
- [Contribuidores](#contribuidores)

---

## Estrutura do repositório

```
database-scripts/
├── Admin/              # Criação do banco e do usuário de acesso (uso manual, sem Docker)
├── DDL/                # Scripts de criação das tabelas (CREATE TABLE)
├── DML/                # Scripts de carga de dados e consultas (INSERT / SELECT)
├── Models/             # Modelagem do banco (MySQL Workbench, .mwb)
├── OLD_Archives/       # Versões antigas dos scripts, mantidas apenas como histórico
├── docker-compose.yml  # MySQL em container, já com DDL e DML aplicados
├── .env.example        # Modelo das variáveis do Docker (copie para .env)
├── .gitignore
└── README.md
```

| Item | Conteúdo |
|---|---|
| `Admin` | Script de criação do banco e do usuário da aplicação (necessário só no modo manual) |
| `DDL` | Estrutura do banco `argos_db` (tabelas, chaves e índices) |
| `DML` | Inserts de exemplo e consultas de validação |
| `Models` | Diagrama EER editável no MySQL Workbench |
| `OLD_Archives` | Arquivos descontinuados. **Não utilize** em novos ambientes |
| `docker-compose.yml` | Sobe o MySQL 8.4 em container e executa o DDL e o DML na primeira criação |
| `.env.example` | Modelo com as senhas, usuário e porta do container. O `.env` real **não vai para o Git** |

---

## Pré-requisitos

**Opção recomendada (Docker):**

- Docker Desktop (no Windows, com o backend WSL 2)
- Um cliente SQL para consultar o banco (MySQL Workbench ou DBeaver), opcional

**Opção manual:**

- MySQL 8.0 ou superior instalado na máquina
- Cliente SQL: MySQL Workbench, DBeaver ou o cliente `mysql` em linha de comando

Para abrir e editar a modelagem em `Models/`, é preciso ter o MySQL Workbench.

---

## Subindo o banco com Docker (recomendado)

O container sobe o MySQL, cria o banco `argos_db`, o usuário da aplicação e executa os scripts de DDL e DML automaticamente. Ninguém precisa instalar o MySQL na máquina.

### 1. Instale o Docker

Instale o Docker Desktop (docker.com) e abra o programa até aparecer **Engine running**. Confirme no terminal:

```bash
docker --version
docker run hello-world
```

### 2. Crie o arquivo `.env`

Na raiz do repositório, copie o modelo e troque as senhas:

```bash
# Windows
copy .env.example .env

# Linux / macOS
cp .env.example .env
```

| Variável | Descrição |
|---|---|
| `MYSQL_ROOT_PASSWORD` | Senha do usuário `root` (administração) |
| `MYSQL_DATABASE` | Nome do banco (`argos_db`) |
| `MYSQL_USER` | Usuário usado pelas aplicações (Java e Python) |
| `MYSQL_PASSWORD` | Senha desse usuário |
| `MYSQL_PORT` | Porta do **seu computador** que leva ao MySQL do container (padrão `3306`) |

> **O `.env` contém senhas e não deve ser commitado.** Ele já deve estar no `.gitignore`. Só o `.env.example` vai para o repositório.

### 3. Libere a porta

Se você tem um MySQL instalado na máquina rodando na porta 3306, escolha uma das opções:

- **Parar o MySQL local** (PowerShell como administrador): `net stop MySQL80` (o nome do serviço pode variar, veja em `services.msc`). É o mais simples, porque as aplicações continuam usando a porta 3306.
- **Usar outra porta:** coloque `MYSQL_PORT=3307` no `.env` e ajuste a porta nas aplicações (o `config.py` do Python precisa aceitar uma porta).

### 4. Suba o banco

```bash
docker compose up -d
docker compose logs -f mysql
```

Aguarde a mensagem `ready for connections` (na primeira vez demora mais, porque ele executa os scripts). Saia dos logs com `Ctrl+C`.

### 5. Confira

```bash
docker compose ps
docker exec -it argos-mysql mysql -uroot -p argos_db -e "SHOW TABLES;"
```

O `docker compose ps` deve mostrar o serviço como `healthy`. A segunda linha pede a senha do `root` e deve listar as 12 tabelas.

### Como o container funciona

| Item | Detalhe |
|---|---|
| Imagem | `mysql:8.4` |
| Nome do container | `argos-mysql` |
| Dados | Ficam no volume `argos_mysql_data`, e por isso sobrevivem a `stop`, `start` e `down` |
| Scripts de inicialização | `DDL/script_tabelas_sla.sql` (`01-ddl.sql`) e depois `DML/script_inserts_SLA.sql` (`02-dml.sql`) |
| Reinício | Sobe sozinho com o Docker Desktop (`restart: unless-stopped`) |
| Healthcheck | O Docker testa periodicamente se o MySQL já aceita conexões. Isso mostra `healthy` em `docker compose ps` e permite que outros serviços esperem o banco ficar pronto |
| Idioma e horário | `utf8mb4` e fuso `America/Sao_Paulo` |

> **Os scripts de DDL e DML rodam apenas na primeira criação do banco** (quando o volume está vazio). Se você alterar um script e quiser aplicá-lo, recrie o banco com `docker compose down -v` seguido de `docker compose up -d`. **Isso apaga todos os dados.**

### Comandos do dia a dia

| Comando | O que faz |
|---|---|
| `docker compose up -d` | Sobe o banco em segundo plano |
| `docker compose stop` / `docker compose start` | Para e liga o banco, **mantendo** os dados |
| `docker compose logs -f mysql` | Acompanha os logs |
| `docker compose down` | Remove o container, **mantendo** os dados no volume |
| `docker compose down -v` | Remove o container **e os dados**. Use para recriar o banco do zero |
| `docker exec -it argos-mysql mysql -uroot -p` | Abre o terminal do MySQL dentro do container |

### Levando dados de um MySQL local para o Docker

O container começa apenas com os dados de exemplo do DML. Para trazer dados que você já tem no MySQL local (com o container já rodando):

```bash
mysqldump -u root -p argos_db > backup.sql
docker exec -i argos-mysql mysql -uroot -p argos_db < backup.sql
```

---

## Subindo o banco manualmente (sem Docker)

Execute os scripts **sempre nesta ordem**:

1. **Admin:** cria o banco e o usuário de acesso (se for usar um usuário dedicado).
2. **DDL:** cria as tabelas.
3. **DML:** popula o banco com os dados de exemplo.

```bash
mysql -u root -p < Admin/<script_de_banco_e_usuario>.sql
mysql -u root -p < DDL/script_tabelas_sla.sql
mysql -u root -p < DML/script_inserts_SLA.sql
```

> **Atenção:** o script de DDL executa `DROP TABLE IF EXISTS` antes de recriar cada tabela, para poder ser rodado várias vezes. Isso **apaga todos os dados** existentes no banco `argos_db`. Não execute em um ambiente com dados que você queira manter.

---

## Conectando as aplicações ao banco

Com o Docker, o banco fica acessível em `localhost`, na porta definida em `MYSQL_PORT`, com o usuário e a senha do `.env`.

### `java-jira` (Spring Boot)

No `application.properties`:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/argos_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
spring.datasource.username=<MYSQL_USER do .env>
spring.datasource.password=<MYSQL_PASSWORD do .env>
```

O parâmetro `allowPublicKeyRetrieval=true` é necessário: o MySQL 8 usa o método de login `caching_sha2_password`, e sem ele a conexão sem SSL falha com `Public Key Retrieval is not allowed`.

### `monitoring-scripts` (Python)

No `.env` do projeto:

```
DB_HOST=localhost
DB_DATABASE=argos_db
DB_USER=<MYSQL_USER do .env>
DB_PASSWORD=<MYSQL_PASSWORD do .env>
```

### Cliente SQL (Workbench / DBeaver)

Crie uma conexão em `localhost`, na porta do `MYSQL_PORT`, com o usuário e a senha do `.env` (ou `root`, para administração).

> Se algum serviço passar a rodar **dentro** de um container no mesmo `docker-compose`, o host do banco deixa de ser `localhost` e passa a ser o nome do serviço (`mysql`).

---

## Modelo de dados

Banco: `argos_db`

```mermaid
erDiagram
    EMPRESA_FORNECEDORA ||--o{ USUARIO : "emprega"
    USUARIO ||--o{ USUARIO : "é gestor de"
    USUARIO ||--o{ USUARIO_EMPRESA : "acessa"
    EMPRESA_CLIENTE ||--o{ USUARIO_EMPRESA : "é acessada por"
    EMPRESA_CLIENTE ||--o{ DISPOSITIVO : "possui"
    EMPRESA_CLIENTE ||--o{ CONTRATO_SLA : "contrata"
    CATEGORIA ||--o{ MODELO : "agrupa"
    MODELO ||--o{ DISPOSITIVO : "define"
    DISPOSITIVO ||--o{ COMPONENTE : "contém"
    TIPO_COMPONENTE ||--o{ COMPONENTE : "classifica"
    COMPONENTE ||--o{ ALERTA : "gera"
    DISPOSITIVO ||--o{ INDISPONIBILIDADE : "sofre"
```

### Tabelas

| Tabela | Descrição |
|---|---|
| `empresa_fornecedora` | Empresa que presta o serviço de monitoramento e à qual os usuários pertencem (ex.: Cisco Systems) |
| `empresa_cliente` | Empresas monitoradas, identificadas por CNPJ |
| `usuario` | Usuários da plataforma, com cargo, token de cadastro e relação de gestor (`gestor_id`) |
| `usuario_empresa` | Define quais empresas clientes cada usuário pode acessar (N:N) |
| `categoria` | Categoria do equipamento (Switch, Firewall, Router) |
| `modelo` | Modelo do equipamento, com SKU, vinculado a uma categoria |
| `dispositivo` | Equipamento de uma empresa cliente, identificado por IP e **endereço MAC único** |
| `tipo_componente` | Tipo de componente monitorado (CPU, Rede, RAM, Disco) e a unidade de medida da capacidade |
| `componente` | Componente de um dispositivo, com capacidade e limiares de atenção, alto e crítico |
| `Contrato_SLA` | Nível de SLA (Silver, Gold, Platinum), prazo de resposta e status do contrato |
| `Alerta` | Alertas gerados quando um componente ultrapassa um limiar |
| `indisponibilidade` | Períodos em que um dispositivo ficou fora do ar. `fim_indisp` nulo indica indisponibilidade em andamento |

### Pontos importantes

- O `endereco_mac` em `dispositivo` é o que o `monitoring-scripts` e o `java-jira` usam para identificar a máquina. Para testar com uma máquina real, cadastre o MAC dela.
- Os limiares em `componente` (`limiar_atencao`, `limiar_alto`, `limiar_critico`) são específicos de cada componente. Hoje o `java-jira` abre chamado apenas quando o uso passa do `limiar_critico`.
- Para o monitoramento funcionar, o dispositivo precisa ter cadastrados os componentes de **CPU, RAM, Disco e Rede**. Os nomes em `tipo_componente` precisam ser exatamente esses.
- `tipo_componente.unidade_medida` descreve a unidade da **capacidade** (ex.: GB para disco), e não a do valor medido, que chega em porcentagem.

---

## Dados de exemplo

O script de DML cria um cenário de demonstração:

- 1 empresa fornecedora (Cisco Systems)
- 4 empresas clientes, cada uma com contrato de SLA de um nível diferente
- 4 usuários (1 gerente com acesso a todas as empresas e os demais com acesso parcial)
- 8 dispositivos (switches, firewalls e roteadores) com 26 componentes
- Alertas de atenção e críticos, além de indisponibilidades encerradas e em andamento

Ao final, o script executa consultas de conferência (usuários e empresas, dispositivos por empresa, alertas e indisponibilidades).

> Os dados são fictícios. Os MACs, CNPJs e senhas dos usuários servem **apenas para testes**. Nunca use essas credenciais fora de ambiente de desenvolvimento, e grave sempre o **hash** da senha na coluna `senha_hash`.

> Os MACs de exemplo (`00:1A:2B:...`) não são de máquinas reais. Para o monitoramento coletar dados da sua máquina, cadastre o seu MAC em `dispositivo` e os 4 componentes dele em `componente`.

---

## Problemas comuns

| Sintoma | Causa provável | Solução |
|---|---|---|
| `error during connect` / "cannot find the file specified" | Docker Desktop fechado | Abra o Docker Desktop e espere o **Engine running** |
| `port is already allocated` | O MySQL local usa a porta 3306 | Pare o serviço local ou mude o `MYSQL_PORT` |
| `Access denied for user` depois de mudar a senha no `.env` | A senha fica gravada no volume na primeira criação | Recrie o banco: `docker compose down -v` e `docker compose up -d` |
| As tabelas não foram criadas ou o DDL/DML alterado não aparece | Os scripts só rodam quando o volume está vazio | `docker compose down -v` e `docker compose up -d` (apaga os dados) |
| `Public Key Retrieval is not allowed` | Falta `allowPublicKeyRetrieval=true` na URL do Java | Adicione o parâmetro na URL do banco |
| `Authentication plugin 'caching_sha2_password' is not supported` | Biblioteca Python antiga | `pip install --upgrade mysql-connector-python` |
| O Python não conecta usando outra porta | O `config.py` pode não ler `DB_PORT` | Use a porta 3306 ou adicione o parâmetro `port` na conexão |
| `docker compose ps` mostra `starting` por muito tempo | O MySQL ainda executa os scripts | Acompanhe com `docker compose logs -f mysql` |

---

## Convenções

- Banco e tabelas em `snake_case`, com exceção de `Contrato_SLA` e `Alerta`, que seguem o padrão do modelo original (atenção à diferença de maiúsculas e minúsculas em servidores Linux).
- Chaves primárias no formato `id_<tabela>`.
- Chaves estrangeiras nomeadas como `fk_<tabela>_<referência>`.
- Mensagens de commit seguem o padrão de prefixos (`Feat`, `Chore`, `refactor`).
- Scripts antigos vão para `OLD_Archives/` em vez de serem apagados.
- Senhas e `.env` nunca vão para o Git. Só o `.env.example`.

---

## Repositórios relacionados

| Repositório | Papel |
|---|---|
| [site-institucional](https://github.com/Grupo-9-Projeto/site-institucional) | Front-end |
| [web-data-viz](https://github.com/Grupo-9-Projeto/web-data-viz) | Back-end (Node.js) |
| [java-spring-email](https://github.com/Grupo-9-Projeto/java-spring-email) | Serviço de envio de e-mail e cadastro de usuário |
| [java-jira](https://github.com/Grupo-9-Projeto/java-jira) | Abre chamados no Jira quando um componente passa do limite crítico |
| [monitoring-scripts](https://github.com/Grupo-9-Projeto/monitoring-scripts) | Scripts de coleta de métricas das máquinas |

---

## Contribuidores

| Nome | GitHub |
|---|---|
| Marcelo | [@marceloo27](https://github.com/marceloo27) |
| Eduardo Pereira | [@EduardoPQueiroz](https://github.com/EduardoPQueiroz) |
| Lucas de Britto Cruz | [@lucas-britto-dev](https://github.com/lucas-britto-dev) |