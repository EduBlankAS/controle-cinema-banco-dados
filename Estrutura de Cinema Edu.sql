-- ===========================================
-- BANCO DE DADOS: CONTROLE DE CINEMA
-- Autor: Eduardo Blank Arrais Silva
-- Disciplina: Banco de Dados 1
-- ===========================================

-- Remove o banco antigo, caso exista
DROP DATABASE IF EXISTS cinema_db;

-- Cria um novo banco de dados
CREATE DATABASE cinema_db;

-- Seleciona o banco
USE cinema_db;

-- ===========================================
-- TABELA CINEMA
-- Armazena os cinemas cadastrados.
-- 'NOT NULL' obriga que o campo seja preenchido
-- 'UNIQUE' impede que o mesmo nome seja cadastrado duas vezes
-- ===========================================

CREATE TABLE cinema(
    id_cinema INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    endereco VARCHAR(150) NOT NULL,

    CONSTRAINT uk_cinema UNIQUE (nome, endereco)
);

-- ===========================================
-- TABELA FILME
-- Guarda as informações dos filmes.
-- Cada filme possui um diretor.
-- ===========================================

CREATE TABLE filme(
    id_filme INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    titulo_original VARCHAR(100) NOT NULL,
    genero VARCHAR(50) NOT NULL,
    duracao INT CHECK (duracao > 0),
    diretor VARCHAR(100) NOT NULL
);

-- ==========================
-- TABELA ATOR
-- ==========================

CREATE TABLE ator(
    id_ator INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    nacionalidade VARCHAR(50),
    data_nascimento DATE
);

-- ==========================
-- TABELA FILME_ATOR
-- ==========================

CREATE TABLE filme_ator(
    id_filme INT,
    id_ator INT,

    PRIMARY KEY(id_filme,id_ator),

    FOREIGN KEY(id_filme)
        REFERENCES filme(id_filme),

    FOREIGN KEY(id_ator)
        REFERENCES ator(id_ator)
);

-- ==========================
-- TABELA SESSAO
-- 'ON DELETE CASCADE' remove automaticamente as sessões
-- quando um cinema ou um filme é excluído.
-- ==========================

CREATE TABLE sessao(
    id_sessao INT AUTO_INCREMENT PRIMARY KEY,
    id_cinema INT,
    id_filme INT,
    horario TIME NOT NULL,

    FOREIGN KEY(id_cinema)
		REFERENCES cinema(id_cinema)
		ON DELETE CASCADE,

	FOREIGN KEY(id_filme)
        REFERENCES filme(id_filme)
        ON DELETE CASCADE
);

-- ==========================
-- DADOS
-- ==========================
-- Inserindo cinemas de exemplo

INSERT INTO cinema(nome,endereco)
VALUES
('Cine Vision', 'Carlos Bras, 23'),
('Cine Zorra', 'Avenida Barone, 50'),
('CineMax','Sau Brandalise, 89'),
('Cine Vip','Avenida Brasil, 150');

INSERT INTO filme
(titulo,titulo_original,genero,duracao,diretor)
VALUES
('Titanic','Titanic','Romance',194,'James Cameron'),
('Jumanji','Jumanji','Ficção',134,'Justin'),
('Guerra Mundial Z','Guerra Mundial Z','Ação',142,'David Beckham'),
('A Origem','Inception','Ficção',148,'Christopher Nolan');

INSERT INTO ator
(nome,nacionalidade,data_nascimento)
VALUES
('Leonardo DiCaprio','Americano','1974-11-11'),
('Robert Downey Jr', 'Americano', '1965-04-04'),
('Fausto Silva','Brasileiro', '2001-03-01'),
('Tom Hardy','Britânico','1977-09-15');

INSERT INTO filme_ator (id_filme, id_ator)
VALUES
(1,1),
(1,2),
(2,1),
(4,3),
(3,4),
(2,3);

INSERT INTO sessao
(id_cinema,id_filme,horario)
VALUES
(1,1,'19:30:00'),
(1,2,'21:30:00'),
(1,2,'20:00:00'),
(2,2,'18:00:00');

-- ==========================
-- EXEMPLO DE EXCLUSÃO
-- ==========================

-- Exemplo (não executar):
-- DELETE FROM cinema
-- WHERE id_cinema = 1;

-- ==========================================
-- CONSULTAS PARA TESTAR O BANCO
-- 'SELECT' Escolhe quais informações serão exibidas.
-- ==========================================

-- Lista todos os cinemas
SELECT * FROM cinema;

-- Lista todos os filmes
SELECT * FROM filme;

-- Lista todos os atores
SELECT * FROM ator;

-- Lista todos os filmes que um mesmo ator esta
SELECT * FROM filme_ator;

-- Mostra em qual cinema cada filme será exibido
-- 'FROM' Define a tabela principal da consulta.
-- 'JOIN' Une duas tabelas relacionadas.
-- 'ON' Define a condição usada para ligar as tabelas.
-- 'AS' Dá um apelido para uma coluna ou tabela.

SELECT
    c.nome AS Cinema,
    f.titulo AS Filme,
    s.horario
FROM sessao s
JOIN cinema c
ON s.id_cinema = c.id_cinema
JOIN filme f
ON s.id_filme = f.id_filme;

-- Mostra quais atores participam de cada filme
SELECT
    f.titulo,
    a.nome AS ator
FROM filme_ator fa
JOIN filme f ON fa.id_filme = f.id_filme
JOIN ator a ON fa.id_ator = a.id_ator;

-- Mostra quantos atores cada filme possui
-- 'LEFT JOIN' Une as tabelas, mas mantém todos os registros da tabela da esquerda, mesmo sem correspondência.
-- GROUP BY Agrupa registros iguais para realizar funções COUNT
-- 'COUNT()' Conta quantos registros existem.

SELECT
    f.titulo,
    COUNT(fa.id_ator) AS quantidade_atores
FROM filme f
LEFT JOIN filme_ator fa
ON f.id_filme = fa.id_filme
GROUP BY f.id_filme, f.titulo;