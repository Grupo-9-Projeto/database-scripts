# BANCO DE DADOS `argos_db`

### INFORMAÇÕES
Mysql usado para guardar dados referentes ao processo de gerenciamento de recursos promovido pela aplicação da Argos.

---

### Padrões
* **PK:** Prefixo `id_` na frente (`id_empresa`, `id_usuario`).
* **FK:** Sufixo `_id` no final (`empresa_id`, `dispositivo_id`).
* **PK Composta:** Tabela `usuario_dispositivo` usa `(usuario_id, dispositivo_id)`.
* **Nomenclatura:** Tudo em minúsculo, no singular e usando `snake_case`, todas as tabelas estão no singular.
* **Negócio:** Campo `criacao` em todas as tabelas.

---
