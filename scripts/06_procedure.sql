USE db_loja_somy;

/* 22. Consultar produtos com estoque baixo */

DELIMITER $$

CREATE PROCEDURE sp_estoque_baixo(IN limite INT)
BEGIN
SELECT p.nome AS 'Produto', 'Console' AS 'Categoria', p.estoque AS 'Quantidade em Estoque', p.valor_produto AS 'Valor Unitário'
FROM tb_produtos p
INNER JOIN tb_console c
ON p.id_produto = c.produto_id
WHERE p.estoque < limite

UNION ALL
SELECT p.nome, 'Jogo', p.estoque, p.valor_produto
FROM tb_produtos p
INNER JOIN tb_jogos j
ON p.id_produto = j.produto_id
WHERE p.estoque < limite

UNION ALL
SELECT p.nome, 'Acessório', p.estoque, p.valor_produto
FROM tb_produtos p
INNER JOIN tb_acessorios a
ON p.id_produto = a.produto_id
WHERE p.estoque < limite

ORDER BY `Quantidade em Estoque` ASC;
END $$

DELIMITER ;
