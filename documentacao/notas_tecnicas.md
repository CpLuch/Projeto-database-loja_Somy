# Notas técnicas

- O script completo SQL foi usado como fonte principal; o TXT era uma cópia equivalente e não foi duplicado.
- Os scripts foram divididos por finalidade. Os dados de identificação dos funcionários, clientes e fornecedores foram substituídos por valores de demonstração. As referências de fornecedores foram atualizadas conjuntamente; o campo CNPJ conserva seu nome original, mas usa identificadores fictícios `FORN-xxx`.
- Os filtros de atualização dos funcionários passaram a usar os IDs equivalentes. A configuração de atualização segura é restaurada ao final do script 03.
- O comentário SQL mal fechado foi corrigido e o banco passou a declarar UTF-8 (`utf8mb4`).
- O teste de venda sem estoque foi isolado, pois é esperado que gere erro. Os comandos de exclusão foram substituídos por um script opcional de remoção total.
- O relatório acadêmico teve nomes de exemplo ocultados e metadados removidos para publicação; não é a fonte executável. Há diferenças entre o relatório, os diagramas iniciais e o script final.
- O arquivo `modelagem/exportacao_inicial_mydb.sql` é a exportação inicial do Workbench (schema `mydb`), preservada como referência histórica; não execute junto com os scripts finais.
- A trigger valida estoque disponível, mas não efetua baixa automática. Não há automatização de entrada de estoque ou receita no script final.
- Foi feita revisão estática; a execução em servidor MySQL não foi validada neste ambiente. Use uma instância local de testes.
- O projeto é acadêmico e coletivo. Confirme autorização dos demais autores para publicação dos materiais e da imagem antes de tornar o repositório público.
