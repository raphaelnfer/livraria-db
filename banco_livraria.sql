-- Criação do banco de dados
CREATE DATABASE livraria;
USE livraria;

-- Criação da tabela de livros
CREATE TABLE livros (
    id_livro INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    autor VARCHAR(80) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT DEFAULT 0
);

-- Inserção de registros na tabela livros
INSERT INTO livros (titulo, autor, preco, estoque) VALUES
('Dom Casmurro', 'Machado de Assis', 39.90, 12),
('A Revolução dos Bichos', 'George Orwell', 29.50, 8),
('O Pequeno Príncipe', 'Antoine de Saint-Exupéry', 24.00, 20);

-- Criação da tabela de pedidos
CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_livro INT,
    nome_cliente VARCHAR(80) NOT NULL,
    quantidade INT NOT NULL,
    data_pedido DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (id_livro) REFERENCES livros(id_livro)
);

-- Inserção de registros na tabela pedidos
INSERT INTO pedidos (id_livro, nome_cliente, quantidade, data_pedido) VALUES
(1, 'João Pereira', 1, '2025-10-25'),
(2, 'Maria Silva', 2, '2025-10-24'),
(3, 'Ana Souza', 1, '2025-10-23');
