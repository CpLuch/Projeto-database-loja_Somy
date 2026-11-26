USE db_loja_somy;

/* Consultas básicas */
/* 1. Consultar */
select *
from tb_produtos;

/* 2. Listar todos os clientes cadastrados na loja */
SELECT *
FROM tb_cliente;

/* 3. Consultar o nome e o telefone de todos os fornecedores */
SELECT nome, telefone
FROM tb_fornecedor;

/* 4. Listar o nome e o salário de todos os cargos da empresa */
SELECT nome, salario
FROM tb_cargos;

/* 5. Consultar o nome e o preço de todos os produtos */
SELECT nome, valor_produto
FROM tb_produtos;


/* 6. Listar os nomes e as cidades dos funcionários */
SELECT nome, cidade
FROM tb_funcionario;

/* 7. Consultar os jogos cadastrados e suas respectivas plataformas */
SELECT produto_id, plataforma, genero
FROM tb_jogos;

/* 8. Listar os consoles e seus respectivos fabricantes */
SELECT produto_id, fabricante, geracao
FROM tb_console;

/* 9. Consultar todas as despesas da empresa */
SELECT descricao, categoria, valor_pago
FROM tb_despesas;

/* 10. Listar os clientes em ordem alfabética */
SELECT nome, email, telefone
FROM tb_cliente
ORDER BY nome ASC;


/* Queries Intermediárias */
/* 11. Consultar os produtos com estoque igual a zero */
SELECT nome, estoque
FROM tb_produtos
WHERE estoque = 0;

/* 12. Consultar nome dos funcionários por sexo em ordem alfabética*/
SELECT nome as 'Funcionários do sexo Masculino'
from tb_funcionario
where sexo = 'Masculino'
order by nome asc;

/* 13. Listar o total de empregados por cidade*/
SELECT cidade as 'Cidades' , COUNT(*) AS 'Total de Funcionários em cada Cidade'
FROM tb_funcionario
GROUP BY cidade
ORDER BY cidade ASC;

/* 14. Calcular o valor total de cada produto em estoque ordenado pela quantidade */
SELECT nome AS 'Produto', valor_produto AS 'Preço', estoque AS 'Quantidade',
(valor_produto * estoque) AS 'Valor Total'
FROM tb_produtos
WHERE estoque >= 0
ORDER BY estoque DESC;

/* 15. Consultar controles com preços entre R$ 100 e R$ 500 */
SELECT nome as 'Controles', valor_produto as 'Valor Unitário', estoque 'Estoque Disponível'
FROM tb_produtos
WHERE valor_produto BETWEEN 100 AND 500
AND (nome LIKE '%Controle%')
ORDER BY valor_produto ASC;

/* 16. Consultar o desconto de 10% e o valor final dos produtos */
SELECT nome AS 'Produto', valor_produto AS 'Preço Original',
CAST(valor_produto * 0.10 AS DECIMAL(8,2)) AS 'Desconto de 10%',
CAST(valor_produto * 0.90 AS DECIMAL(8,2)) AS 'Valor com Desconto'
FROM tb_produtos
WHERE valor_produto >= 500
ORDER BY valor_produto ASC;

/* 17. Consultar funcionários com salários entre R$ 5.000 e R$ 7.000*/
SELECT f.nome AS 'Funcionário', f.cidade AS 'Cidade', c.nome AS 'Cargo', c.salario AS 'Salário'
FROM tb_funcionario f
INNER JOIN tb_cargos c
ON f.cargo = c.id_cargos
WHERE c.salario >= 5000
AND c.salario <= 7000
ORDER BY c.salario DESC;

/* 18. Consultar vendas */
SELECT v.cod_venda AS 'Código da Venda', c.nome AS 'Cliente', p.nome AS 'Produto', cat.categoria AS 'Categoria', f.nome AS 'Vendedor', v.qnt_item AS 'Quantidade', v.qnt_item * v.valor_unitario AS 'Total da Venda'
FROM tb_vendas v
INNER JOIN tb_cliente c
ON v.cliente_cod = c.cod_cliente
INNER JOIN tb_produtos p
ON v.produto_id = p.id_produto
INNER JOIN tb_funcionario f
ON v.funci_id = f.id_funcionario
INNER JOIN( SELECT produto_id, 'Console' AS categoria
FROM tb_console
UNION ALL
SELECT produto_id, 'Jogo'
FROM tb_jogos
UNION ALL
SELECT produto_id, 'Acessório'
FROM tb_acessorios) cat ON p.id_produto = cat.produto_id
ORDER BY `Total da Venda` DESC;

/* 19. Consultar quantidade e valores das despesas por fornecedor */
SELECT f.Nome AS 'Fornecedor', COUNT(*) AS 'Quantidade de Despesas', ROUND(AVG(d.valor_pago), 2) AS 'Média de Pagamentos', MAX(d.valor_pago) AS 'Maior Despesa', MIN(d.valor_pago) AS 'Menor Despesa', SUM(d.valor_pago) AS 'Total Pago'
FROM tb_despesas d
INNER JOIN tb_fornecedor f
ON d.CNPJ_fornecedor = f.CNPJ
GROUP BY f.CNPJ, f.Nome
ORDER BY SUM(d.valor_pago) DESC;

/* 20. Consultar reposições de produtos com fornecedor e funcionário responsável */
SELECT p.Nome AS 'Produto', f.Nome AS 'Fornecedor', fun.nome AS 'Responsável pela compra', r.qnt_item AS 'Quantidade comprada', r.valor_compra AS 'Valor da Compra', r.data_reposicao AS 'Data da Reposição'
FROM tb_reposicao r
INNER JOIN tb_produtos p
ON r.id_produto = p.id_produto
INNER JOIN tb_fornecedor f
ON r.CNPJ_fornecedor = f.CNPJ
INNER JOIN tb_funcionario fun
ON r.id_funcionario = fun.id_funcionario
ORDER BY r.data_reposicao DESC;
