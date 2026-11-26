USE db_loja_somy;

SET @safe_updates_anterior = @@SQL_SAFE_UPDATES;
SET SQL_SAFE_UPDATES = 0;
/* Adicionando novo atributo a tabela funcionário*/
ALTER TABLE tb_funcionario
ADD COLUMN sexo Enum('Masculino', 'Feminino', 'Outros');

/* Atualização de dados de demonstração por identificador */
UPDATE tb_funcionario SET sexo = 'Outros' WHERE id_funcionario IN (7, 4, 1);
UPDATE tb_funcionario SET sexo = 'Feminino' WHERE id_funcionario = 6;
UPDATE tb_funcionario SET sexo = 'Masculino' WHERE id_funcionario NOT IN (7, 4, 1, 6);

/* Alterando estoque do produto*/
UPDATE tb_produtos
SET estoque = 0
WHERE id_produto in (10001013, 10001011);


SET SQL_SAFE_UPDATES = @safe_updates_anterior;
