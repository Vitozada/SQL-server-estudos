-- Criando tabelas, exemplos e tipos de datos


CREATE TABLE alunos
(
	id int PRIMARY KEY IDENTITY,
	nome VARCHAR(80) NOT NULL,
	cpf CHAR(11) NOT NULL,
	data_nascimento DATE,
	ativo bit DEFAULT 1
)