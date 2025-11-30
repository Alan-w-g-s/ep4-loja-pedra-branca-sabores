# EP4 - Criação e Manipulação de Dados com SQL
**Projeto:** Sistema de Gestão de Pedidos - Loja Pedra Branca Sabores
**Aluno:** Alan Wagner Gonçalves Silva

## Objetivo
Implementar e manipular dados em um banco de dados relacional (MySQL) utilizando scripts SQL (DML), aplicando conceitos de tipos de dados, integridade referencial e operações de INSERT / SELECT / UPDATE / DELETE.

## Estrutura do repositório
```
/sql
  01_create_tables.sql
  02_insert_data.sql
  03_select_queries.sql
  04_updates.sql
  05_deletes.sql
README.md
```

## Requisitos
- MySQL 8.x (ou MariaDB compatível)
- Cliente MySQL ou MySQL Workbench

## Como executar (exemplo via linha de comando)
1. Abra o terminal e conecte ao MySQL:
```bash
mysql -u seu_usuario -p
```

2. Execute os scripts na ordem (ou use um script mestre):
```sql
SOURCE /caminho/para/sql/01_create_tables.sql;
SOURCE /caminho/para/sql/02_insert_data.sql;
SOURCE /caminho/para/sql/03_select_queries.sql;
SOURCE /caminho/para/sql/04_updates.sql;
SOURCE /caminho/para/sql/05_deletes.sql;
```

## Notas sobre os scripts
- `01_create_tables.sql` cria o banco `loja_pedra_branca` e todas as tabelas com chaves primárias e estrangeiras.
- `02_insert_data.sql` popula as tabelas com dados de exemplo coerentes com o minimundo (clientes, produtos, pedidos, itens e pagamentos).
- `03_select_queries.sql` contém 5 consultas exemplares usando JOIN, GROUP BY, WHERE, ORDER BY e LIMIT.

## Consultas de exemplo (explicação)
- Lista de pedidos com cliente e canal (JOIN): útil para relatórios de vendas.
- Total por produto (GROUP BY): identifica os produtos mais vendidos e o faturamento por produto.
- Vendas por canal (GROUP BY): auxilia análise de canais (presencial, WhatsApp, iFood...).
- Itens de um pedido específico (JOIN + WHERE): verificação de composição do pedido.
- Clientes sem e-mail (WHERE): limpeza de dados / comunicação.

## Considerações finais
A ordem de execução respeita dependências (tabelas são criadas antes dos INSERTs). Scripts de DELETE demonstram cuidado com integridade referencial (removendo itens/pagamentos antes de remover pedidos).

---
Gerado automaticamente para a EP4 a partir do modelo lógico da EP3.
