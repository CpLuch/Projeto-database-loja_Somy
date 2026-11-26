# Loja Somy | Banco de Dados MySQL

![MySQL](https://img.shields.io/badge/MySQL-8.x-4479A1?logo=mysql&logoColor=white) ![SQL](https://img.shields.io/badge/SQL-Banco%20de%20Dados-2563EB) ![Projeto](https://img.shields.io/badge/Projeto-Acadêmico-555555)

Projeto acadêmico de Banco de Dados do curso de Análise e Desenvolvimento de Sistemas (ADS) do Centro Universitário do Distrito Federal (UDF), desenvolvido em 2026.

## Sobre o projeto

A Loja Somy é um cenário de comércio de eletrônicos, jogos, consoles e acessórios. O projeto propõe um banco de dados relacional para centralizar cadastros, acompanhar vendas, consultar estoques e reposições e organizar receitas e despesas. O foco é aplicar modelagem de dados, SQL e integridade referencial a um cenário comercial.

## Funcionalidades

- Cadastro de clientes, funcionários, cargos e fornecedores.
- Cadastro de produtos com especialização em consoles, jogos e acessórios.
- Registro de vendas, formas de pagamento, garantias e reposições.
- Registro de receitas vinculadas às vendas e despesas por fornecedor.
- Consultas de estoque, vendas, compras e despesas com cálculos e agregações.
- Stored procedure para identificar produtos abaixo de um limite de estoque.
- Trigger para impedir vendas cuja quantidade ultrapasse o estoque disponível.

> A trigger valida a disponibilidade, mas não realiza baixa automática de estoque. Este projeto é um banco de dados acadêmico, não uma aplicação comercial completa.

## Tecnologias e conhecimentos aplicados

| Área | Recursos |
| --- | --- |
| Banco de dados | MySQL, SQL |
| Modelagem | MER, EER, BRModelo, MySQL Workbench |
| Integridade | PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL |
| Tipos de dados | INT, VARCHAR, DECIMAL, DATE, ENUM |
| Consultas | SELECT, WHERE, ORDER BY, GROUP BY, INNER JOIN, UNION ALL, LIKE, BETWEEN, IN |
| Análise de dados | COUNT, SUM, AVG, MIN, MAX, ROUND, CAST e colunas calculadas |
| Programação no banco | Stored procedures, triggers, SIGNAL, ALTER TABLE e UPDATE |

## Modelagem do banco de dados

O projeto possui modelagem conceitual, lógica e física. O script final utiliza 12 tabelas e relaciona os cadastros às operações comerciais. Os diagramas representam etapas da modelagem; o script final é a referência para execução.

### Modelo Entidade-Relacionamento (MER)

![Diagrama MER da Loja Somy](diagramas/mer.png)

### Modelo EER (MySQL Workbench)

![Diagrama EER da Loja Somy](diagramas/eer.png)

### Tabelas do script final

| Área | Tabelas |
| --- | --- |
| Cadastros | `tb_funcionario`, `tb_cargos`, `tb_cliente`, `tb_fornecedor` |
| Produtos | `tb_produtos`, `tb_console`, `tb_jogos`, `tb_acessorios` |
| Operações | `tb_vendas`, `tb_reposicao` |
| Financeiro | `tb_receita`, `tb_despesas` |

## Estrutura do repositório

```text
.
├── README.md
├── scripts/
│   ├── 01_criar_banco.sql
│   ├── 02_inserir_dados.sql
│   ├── 03_atualizar_dados.sql
│   ├── 04_consultas.sql
│   ├── 05_trigger.sql
│   └── 06_procedure.sql
├── diagramas/          # MER e EER em PNG
├── modelagem/          # Modelo .mwb e exportação inicial
├── documentacao/       # Relatório e notas técnicas
├── assets/             # Imagem original do projeto
└── testes/             # Exemplos e exclusão opcional
```

## Como executar

1. Instale o MySQL Server (recomendado: 8.x) e o MySQL Workbench.
2. Clone ou baixe o repositório.
3. Abra uma conexão local de testes com permissões para criar bancos, tabelas, triggers e procedures.
4. Abra os seis arquivos da pasta `scripts/` e execute-os na ordem numérica, em uma instância que ainda não contenha `db_loja_somy`.
5. Execute as consultas e os testes opcionais separadamente.

O arquivo `testes/02_venda_sem_estoque.sql` deve produzir uma mensagem de estoque insuficiente. O arquivo `testes/99_excluir_banco_OPCIONAL.sql` apaga o banco inteiro: não faz parte da instalação.

## Exemplos de consultas

### Valor total dos produtos em estoque

```sql
SELECT nome AS Produto,
       valor_produto AS Preco,
       estoque AS Quantidade,
       valor_produto * estoque AS Valor_Total
FROM tb_produtos
WHERE estoque >= 0
ORDER BY estoque DESC;
```

### Produtos com estoque abaixo de cinco unidades

```sql
CALL sp_estoque_baixo(5);
```

A procedure utiliza JOIN e UNION ALL para apresentar consoles, jogos e acessórios em um mesmo resultado. A trigger `trg_verificar_estoque` utiliza `BEFORE INSERT` e `SIGNAL SQLSTATE '45000'` para sinalizar quantidade superior à disponível.

## Documentação

- [Relatório acadêmico (versão para publicação)](documentacao/relatorio_academico.pdf)
- [Notas técnicas, ajustes e limitações](documentacao/notas_tecnicas.md)
- [Modelo editável do MySQL Workbench](modelagem/loja_somy.mwb)

## Contexto acadêmico

Projeto acadêmico coletivo de ADS – UDF (2026), apresentado no portfólio de [Ricardo Henrique](https://github.com/CpLuch). Os cadastros de demonstração foram anonimizados para a versão pública. O código foi revisado estaticamente; a execução em MySQL ainda precisa ser validada.
