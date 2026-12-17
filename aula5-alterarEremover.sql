-- Atualizando Registros

select * from alunos;

/*
UPDATE tabela
SET campo=valor, campo = valor1, campo2 = campo2 + 'x'
where filtro
*/

UPDATE alunos 
SET data_nascimento=GETDATE(), ativo=1;


-- Excluindo Registros

--DELETE FROM alunos; -> apaga a tabela e seus registros
--TRUNCATE TABLE alunos; -> mais indicado para apenas apagar os registros da tabela
--DELETE TOP (1) FROM alunos; -> informando a qtd de registros que quero apagar
--DELETE TOP (1) PERCENT FROM alunos; -> excluindo registros baseado em porcentagem


SELECT * FROM alunos;

DELETE TOP (1) FROM alunos;