# Database Scripts

Repositório com os scripts de banco de dados (MySQL) do projeto **Argos**, plataforma de monitoramento de dispositivos de rede com controle de **SLA**, alertas e indisponibilidade.

Aqui ficam a modelagem, a criação das tabelas (DDL) e os dados de exemplo (DML) usados pelos demais repositórios do projeto.

---

## Sumário

- [Estrutura do repositório](#estrutura-do-repositório)
- [Pré-requisitos](#pré-requisitos)
- [Como executar](#como-executar)
- [Modelo de dados](#modelo-de-dados)
- [Dados de exemplo](#dados-de-exemplo)
- [Convenções](#convenções)
- [Repositórios relacionados](#repositórios-relacionados)
- [Contribuidores](#contribuidores)

---

## Estrutura do repositório

```
database-scripts/
├── Admin/          # Criação do banco e do usuário de acesso
├── DDL/            # Scripts de criação das tabelas (CREATE TABLE)
├── DML/            # Scripts de carga de dados e consultas (INSERT / SELECT)
├── Models/         # Modelagem do banco (MySQL Workbench, .mwb)
├── OLD_Archives/   # Versões antigas dos scripts, mantidas apenas como histórico
├── .gitignore
└── README.md
```

| Pasta | Conteúdo |
|---|---|
| `Admin` | Script de criação do banco e do usuário da aplicação |
| `DDL` | Estrutura do banco `argos_db` (tabelas, chaves e índices) |
| `DML` | Inserts de exemplo e consultas de validação |
| `Models` | Diagrama EER editável no MySQL Workbench |
| `OLD_Archives` | Arquivos descontinuados. **Não utilize** em novos ambientes |

---

## Pré-requisitos

- MySQL 8.0 ou superior (testado com a sintaxe do 5.7+)
- Cliente SQL: MySQL Workbench, DBeaver ou o cliente `mysql` em linha de comando
- MySQL Workbench, caso queira abrir e editar a modelagem em `Models/`

---

## Como executar

Execute os scripts **sempre nesta ordem**:

1. **Admin:** cria o banco e o usuário de acesso (se for usar um usuário dedicado).
2. **DDL:** cria as tabelas.
3. **DML:** popula o banco com os dados de exemplo.

Exemplo pela linha de comando:

```bash
mysql -u root -p < Admin/database_user.sql
mysql -u root -p < DDL/script_tabelas_sla.sql
mysql -u root -p < DML/script_inserts_SLA.sql
```

> **Atenção:** o script de DDL executa `DROP TABLE IF EXISTS` antes de recriar cada tabela, para poder ser rodado várias vezes. Isso **apaga todos os dados** existentes no banco `argos_db`. Não execute em um ambiente com dados que você queira manter.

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
| `tipo_componente` | Tipo de componente monitorado (CPU, Rede, RAM, Disco) e sua unidade de medida |
| `componente` | Componente de um dispositivo, com capacidade e limiares de atenção, alto e crítico |
| `Contrato_SLA` | Nível de SLA (Silver, Gold, Platinum), prazo de resposta e status do contrato |
| `Alerta` | Alertas gerados quando um componente ultrapassa um limiar |
| `indisponibilidade` | Períodos em que um dispositivo ficou fora do ar. `fim_indisp` nulo indica indisponibilidade em andamento |

### Pontos importantes

- O `endereco_mac` em `dispositivo` é o que o projeto de monitoramento (`monitoring-scripts`) usa para identificar a máquina que está coletando dados. Para testar com uma máquina real, cadastre o MAC dela.
- Os limiares em `componente` (`limiar_atencao`, `limiar_alto`, `limiar_critico`) são específicos de cada componente.
- Para o monitoramento coletar tudo corretamente, o dispositivo deve ter cadastrados os componentes de **CPU, RAM, Disco e Rede**.

---

## Dados de exemplo

O script de DML cria um cenário de demonstração:

- 1 empresa fornecedora (Cisco Systems)
- 4 empresas clientes, cada uma com contrato de SLA de um nível diferente
- 4 usuários (1 gerente com acesso a todas as empresas e analistas com acesso parcial)
- 8 dispositivos (switches, firewalls e roteadores) com 26 componentes
- Alertas de atenção e críticos, além de indisponibilidades encerradas e em andamento

Ao final, o script executa consultas de conferência (usuários e empresas, dispositivos por empresa, alertas e indisponibilidades).

> Os dados são fictícios. Os MACs, CNPJs e senhas dos usuários servem **apenas para testes**. Nunca use essas credenciais fora de ambiente de desenvolvimento, e grave sempre o **hash** da senha na coluna `senha_hash`.

---

## Convenções

- Banco e tabelas em `snake_case`, com exceção de `Contrato_SLA` e `Alerta`, que seguem o padrão do modelo original (atenção à diferença de maiúsculas e minúsculas em servidores Linux).
- Chaves primárias no formato `id_<tabela>`.
- Chaves estrangeiras nomeadas como `fk_<tabela>_<referência>`.
- Mensagens de commit seguem o padrão de prefixos (`Feat`, `Chore`, `refactor`).
- Scripts antigos vão para `OLD_Archives/` em vez de serem apagados.

---

## Repositórios relacionados

| Repositório | Papel |
|---|---|
| [site-institucional](https://github.com/Grupo-9-Projeto/site-institucional) | Front-end |
| [web-data-viz](https://github.com/Grupo-9-Projeto/web-data-viz) | Back-end (Node.js) |
| [java-spring-email](https://github.com/Grupo-9-Projeto/java-spring-email) | Serviço de envio de e-mail e cadastro de usuário |
| [java-jira](https://github.com/Grupo-9-Projeto/java-jira) | Integração com o Jira |
| [monitoring-scripts](https://github.com/Grupo-9-Projeto/monitoring-scripts) | Scripts de coleta de métricas das máquinas |

---

## Contribuidores

| Nome | GitHub |
|---|---|
| Marcelo | [@marceloo27](https://github.com/marceloo27) |
| Eduardo Pereira | [@EduardoPQueiroz](https://github.com/EduardoPQueiroz) |
| Lucas de Britto Cruz | [@lucas-britto-dev](https://github.com/lucas-britto-dev) |
