-- distinct traz dados sem copias/duplicados

SELECT DISTINCT cidade,estado
from alunos;


-- order by

Select * 
from alunos
ORDER BY nome;

Select * 
from alunos
ORDER BY nome desc;

Select *
from alunos
order by cpf asc, nome asc, estado asc;


-- ordena pela coluna dependendo do numero
Select * 
from alunos
ORDER BY 3 desc;  