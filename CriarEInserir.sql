use DesenvolvedorIO;

CREATE TABLE alunos
(
id int PRIMARY KEY IDENTITY,
nome VARCHAR(80) NOT NULL,
cpf CHAR(11) NOT NULL,
cidade VARCHAR(60) NOT NULL,
estado CHAR(2) NOT NULL,
data_nascimento DATE,
ativo bit DEFAUlT 1
)

CREATE TABLE categorias
(
  id int PRIMARY KEY IDENTITY,
  descricao VARCHAR(80) NOT NULL,
  cadastrado_em DATETIME DEFAULT GETDATE()
)

CREATE TABLE cursos
(
 id int PRIMARY KEY IDENTITY,
 categoria_id int not null,
 descricao varchar(80) not null,
 total_horas int not null,
 valor decimal(12,2) not null default 0,
 cadastrado_em datetime default getdate(),
 ativo bit default 1, 
 CONSTRAINT fk_categoria_id FOREIGN KEY (categoria_id) REFERENCES categorias(id)
)

CREATE TABLE alunos_cursos
(
  aluno_id int not null,
  curso_id int not null,
  cadastrado_em datetime default getdate(),
  CONSTRAINT pk_alunos_cursos PRIMARY KEY(aluno_id, curso_id),
  CONSTRAINT fk_aluno_id FOREIGN KEY (aluno_id) REFERENCES alunos(id),
  CONSTRAINT fk_curso_id FOREIGN KEY (curso_id) REFERENCES cursos(id)
)

-- inserindo registros nas tabelas

select * from alunos;

INSERT INTO alunos(nome, cpf, cidade, estado, data_nascimento)
VALUES ('Rafael', '00000000001', 'Aracaju', 'SE', '2000-01-01'),
	   ('Vitor', '00000000002', 'São paulo', 'SP', '2000-02-02'),
	   ('Marcelo', '00000000003', 'Santos', 'SP', '2000-03-03'),
	   ('Davi', '00000000004', 'Belo Horizonte', 'MG', '2000-03-03'),
	   ('Moises', '00000000005', 'Salvador', 'BA', '2000-03-03');

INSERT INTO categorias(descricao)
Values ('Acesso a dados'),
       ('WEB'),
	   ('Segurança');

INSERT INTO cursos(descricao, categoria_id, total_horas, valor)
VALUES ('EF CORE', 1, 17, 300),
	   ('SQL server', 1, 5, 200),
	   ('ASP.NET Core Enterprise', 3, 5, 200),
	   ('Fundamentos Identity server', 2, 5, 200);

INSERT INTO alunos_cursos(aluno_id, curso_id)
VALUES (1,1),
	   (1,2),
	   (2,3),
	   (3,1),
	   (4,4),
	   (5,1),
	   (5,2),
	   (5,3);

Select * from categorias;
Select * from alunos;
Select * from alunos_cursos;
Select * from cursos;