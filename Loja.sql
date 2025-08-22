CREATE DATABASE Loja;
USE Loja;

-- Tabela de Categorias
CREATE TABLE ProdutoCategoria (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Nome VARCHAR(100) NOT NULL
);

-- Tabela de Produtos
CREATE TABLE Produto (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Nome VARCHAR(100) NOT NULL,
    CategoriaId INT NOT NULL,
    FOREIGN KEY (CategoriaId) REFERENCES ProdutoCategoria(Id)
);

-- Tabela de Estoque
CREATE TABLE ProdutoEstoque (
    Id INT PRIMARY KEY IDENTITY(1,1),
    ProdutoId INT NOT NULL,
    Quantidade INT NOT NULL,
    FOREIGN KEY (ProdutoId) REFERENCES Produto(Id)
);

-- Tabela de Clientes
CREATE TABLE Cliente (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Titulo VARCHAR(20) NULL,
    PrimeiroNome VARCHAR(50) NULL,
    MeioInicial VARCHAR(5) NULL,
    UltimoNome VARCHAR(50) NULL
);

-- Categorias
INSERT INTO ProdutoCategoria (Nome) VALUES ('Roupas'), ('Eletrônicos'), ('Alimentos');

-- Produtos
INSERT INTO Produto (Nome, CategoriaId) VALUES ('Camiseta', 1), ('Notebook', 2), ('Café', 3);

-- Estoque
INSERT INTO ProdutoEstoque (ProdutoId, Quantidade) VALUES (1, 50), (2, 10), (3, 100);

-- Clientes
INSERT INTO Cliente (Titulo, PrimeiroNome, MeioInicial, UltimoNome) VALUES
('Sr.', 'João', 'A', 'Silva'),
(NULL, 'Maria', NULL, 'Oliveira'),
('Dra.', 'Ana', 'B', NULL);

SELECT 
    p.Nome AS Produto,
    c.Nome AS Categoria,
    e.Quantidade AS Estoque
FROM Produto p
INNER JOIN ProdutoCategoria c ON p.CategoriaId = c.Id
INNER JOIN ProdutoEstoque e ON p.Id = e.ProdutoId;

DELETE p
FROM Produto p
INNER JOIN ProdutoCategoria c ON p.CategoriaId = c.Id
WHERE c.Nome = 'Roupas';

SELECT DISTINCT
    CASE 
        WHEN c.Titulo IS NULL THEN ''
        ELSE c.Titulo + ' '
    END +
    CASE 
        WHEN c.PrimeiroNome IS NULL THEN ''
        ELSE c.PrimeiroNome + ' '
    END +
    CASE 
        WHEN c.MeioInicial IS NULL THEN ''
        ELSE c.MeioInicial + ' '
    END +
    CASE 
        WHEN c.UltimoNome IS NULL THEN ''
        ELSE c.UltimoNome
    END AS NomeCompleto
FROM Cliente c;
