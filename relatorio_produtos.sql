CREATE DATABASE loja;
USE loja;

-- Tabela de produtos
CREATE TABLE produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR(100),
    preco DECIMAL(10,2)
);

-- Tabela de pedidos
CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    data_pedido DATE
);

-- Tabela de itens do pedido
CREATE TABLE itens_pedido (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    id_produto INT,
    quantidade INT,

    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);

-- Dados de exemplo
INSERT INTO produtos (nome_produto, preco) VALUES
('Notebook', 3500.00),
('Mouse', 80.00),
('Teclado', 150.00);

INSERT INTO pedidos (data_pedido) VALUES
('2026-06-25'),
('2026-06-25'),
('2026-06-26');

INSERT INTO itens_pedido (id_pedido, id_produto, quantidade) VALUES
(1,1,1),
(1,2,2),
(2,3,1),
(3,2,3);

-- Procedure
DELIMITER $$

CREATE PROCEDURE relatorio_produtos_por_dia()
BEGIN
    SELECT
        p.data_pedido AS Data,
        SUM(i.quantidade) AS Total_Produtos_Comprados
    FROM pedidos p
    INNER JOIN itens_pedido i
        ON p.id_pedido = i.id_pedido
    GROUP BY p.data_pedido
    ORDER BY p.data_pedido;
END $$

DELIMITER ;

-- Executar
CALL relatorio_produtos_por_dia();