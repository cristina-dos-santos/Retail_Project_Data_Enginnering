create database alunos;
use alunos;

create table alunos(
	id_aluno int primary key,
    nome varchar(100) not null,
    email varchar(150) not null,
    idade int check(idade>=16),
    id_curso int,
    foreign key (id_curso) references curso(id)
);

create table curso (
	id int primary key,
    nome varchar(100) not null unique,
    duracao int not null check(duracao>0)
);

# alterar as tabelas
alter table alunos add unique(email);

#a)
alter table alunos add column (telefone char(15) unique);

#b)
alter table alunos modify column telefone char(20);

#c)
alter table alunos drop column telefone;

#d)
alter table curso add column (preco decimal(10,2));

alter table curso modify column id int auto_increment;

# inserir os registos
insert into curso(nome, duracao, preco) values ('Informática', 3, 2500), ('Gestão', 3, 2200), ('Design', 2, 2000);

#a)
update alunos set email='ana.silva@email.com' where id_aluno=1;

#b)
update curso set preco=preco+preco*0.10 where duracao=3 and id>0;

#c)
delete from alunos where idade<18 and id_aluno>0;

# 2.1.
# Mostra o nome, curso e nota dos alunos que têm nota superior a 16
select alunos.nome, alunos.curso, alunos.nota from alunos where nota>16;

# Mostra o nome e a idade dos alunos que têm 18 anos ou mais e são do curso de Informática
select nome, idade from alunos where idade>=18 and curso='Informática';

# Mostra o nome, curso e cidade dos alunos que são de Lisboa ou do Porto.
select nome, curso, cidade from alunos where cidade='Lisboa' or cidade='Porto';

# 2.2.
# a) Mostra os alunos cujo nome começa por "M".
select * from alunos where nome like 'M%';

# b) Mostra os alunos cujo nome termina em "a".
select * from alunos where nome like '%a';

# c) Mostra os alunos cujo nome tem "Silva" em qualquer posição.
select * from alunos where nome like '%Silva%';

# d) Mostra os alunos cujo nome tem exatamente 4 caracteres.
select * from alunos where char_length(nome)=4;

# 2.3.
# a) por nota da maior para a menor;
select nome, nota, curso from alunos order by nota DESC;

# b) por idade da menor para a maior;
select nome, nota, curso from alunos order by idade ASC;

# c) primeiro por curso alfabeticamente e, dentro de cada curso, por nota da maior para a menor.
select nome, nota, curso from alunos order by curso ASC, nota desc;

# 2.4.
# a) Quantos alunos existem.
select count(*) as numero_alunos from alunos;

# b) Qual é a nota média dos alunos.
select avg(nota) as media_notas from alunos;

# c) Qual é a nota mais alta e a mais baixa.
select max(nota), min(nota) from alunos;

# d) Qual é a soma de todas as notas.
select sum(nota) as soma_notas from alunos;

# e) Quantos alunos têm email preenchido.
select count(*) as email_preenchidos from alunos where email is not null;

# 2.5.
# Mostra quantos alunos existem em cada curso. Depois, mostra a nota média de cada curso.
select count(*) as alunos, avg(nota) from alunos group by curso;

# 2.6.
# Mostra apenas os cursos que têm pelo menos 3 alunos.
select count(*) as alunos, curso from alunos group by curso having count(*)>= 3;

# Depois, mostra apenas os cursos cuja nota média é superior a 15.
select curso from alunos group by curso having avg(nota)>15;

# 2.7.
# Apresenta os cursos cuja média das notas dos alunos com idade igual ou superior a 18 anos 
#seja superior a 15 valores. 
# Os resultados devem ser apresentados por ordem decrescente da média.
select curso, avg(nota) as media_curso from alunos where idade>=18 group by curso having avg(nota)>15 order by avg(nota) desc;

# 2.8.
# Apresenta o nome e a nota dos alunos que:
# •	pertencem ao curso de Informática ou Design; 
# •	têm uma nota entre 15 e 18 valores; 
# •	não vivem em Lisboa. 
# Os resultados devem ser apresentados por ordem alfabética.

select nome, nota from alunos where (curso = 'Informática' or curso = 'Design') and nota between 15 and 19 and cidade not in ('Lisboa') order by nome ASC;

# 2.9.
# Apresenta a cidade e o número de alunos de cada cidade. 
#Considera apenas as cidades que têm, pelo menos, dois alunos.
# Os resultados devem ser apresentados por ordem decrescente do número de alunos.
select cidade, count(*) as alunos from alunos group by cidade having count(cidade)>=2 order by alunos desc;

# 2.10.
# Apresenta o curso, a nota média e a nota mais elevada de cada curso. 
# Considera apenas os cursos cuja nota média seja superior a 15 valores.
# Os resultados devem ser apresentados por ordem decrescente da nota média.
select curso, avg(nota), max(nota) from alunos group by curso having avg(nota)>15 order by avg(nota) desc;

# 2.11.
# Apresenta o curso e o número de alunos com idade igual ou superior a 20 anos.
# Considera apenas os cursos que:
# 	tenham pelo menos dois alunos com 20 ou mais anos; 
# 	tenham uma nota média superior a 15 valores. 
# Os resultados devem ser apresentados por ordem alfabética.

select curso, count(*) as alunos from alunos where idade >= 20 group by curso having alunos >= 2 and avg(nota)>15 order by curso asc;