USE db_loja_somy;

/* Consultas avançadas */
/* 21. Vendas sem estoque */
DELIMITER $$

CREATE TRIGGER trg_verificar_estoque
BEFORE INSERT ON tb_vendas
FOR EACH ROW
BEGIN
    DECLARE estoque_atual INT;
    DECLARE mensagem VARCHAR(128);

    SELECT estoque INTO estoque_atual
    FROM tb_produtos
    WHERE id_produto = NEW.produto_id;

    IF NEW.qnt_item > estoque_atual THEN
        SET mensagem = CONCAT(
            'Estoque insuficiente! Disponivel: ',
            estoque_atual,
            ' unidades.'
        );

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = mensagem;
    END IF;
END $$

DELIMITER ;
