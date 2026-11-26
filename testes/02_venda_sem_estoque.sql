USE db_loja_somy;

-- Resultado esperado: erro SQLSTATE 45000 (estoque insuficiente).
/* Simulando a venda */
INSERT INTO tb_vendas(cod_venda, cliente_cod, produto_id, funci_id, qnt_item, valor_unitario, garantia, data_venda, forma_pag)
VALUES(900001, 1, 10001013, 2, 1, 649.00, '90 dias', CURDATE(), 'Pix');
