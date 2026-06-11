CREATE DATABASE petshop_db;
USE petshop_db;

CREATE TABLE endereco (
    id_endereco INT AUTO_INCREMENT PRIMARY KEY,
    rua VARCHAR(100) NOT NULL,
    numero VARCHAR(10) NOT NULL,
    bairro VARCHAR(80) NOT NULL,
    cidade VARCHAR(80) NOT NULL,
    estado CHAR(2) NOT NULL,
    cep VARCHAR(9) NOT NULL,
    complemento VARCHAR(100)
);

CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(100),
    observacoes TEXT,
    id_endereco INT NOT NULL,

    FOREIGN KEY (id_endereco) REFERENCES endereco(id_endereco)
);

CREATE TABLE funcionario (
    id_funcionario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(100),
    cargo VARCHAR(50) NOT NULL,
    data_admissao DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    id_endereco INT NOT NULL,

    FOREIGN KEY (id_endereco) REFERENCES endereco(id_endereco)
);

CREATE TABLE pet (
    id_pet INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(80) NOT NULL,
    especie VARCHAR(50) NOT NULL,
    raca VARCHAR(50),
    sexo VARCHAR(10) NOT NULL,
    data_nascimento DATE,
    porte VARCHAR(20),
    peso DECIMAL(5,2),
    cor VARCHAR(50),
    observacoes TEXT,
    id_cliente INT NOT NULL,

    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

CREATE TABLE servico (
    id_servico INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(80) NOT NULL,
    descricao TEXT,
    preco DECIMAL(10,2) NOT NULL,
    duracao_estimada TIME,
    ativo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE agendamento (
    id_agendamento INT AUTO_INCREMENT PRIMARY KEY,
    data_agendamento DATE NOT NULL,
    horario_agendamento TIME NOT NULL,
    status VARCHAR(30) NOT NULL,
    observacoes TEXT,
    valor_final DECIMAL(10,2),
    id_pet INT NOT NULL,
    id_servico INT NOT NULL,
    id_funcionario_registro INT NOT NULL,
    id_funcionario_execucao INT NOT NULL,

    FOREIGN KEY (id_pet) REFERENCES pet(id_pet),
    FOREIGN KEY (id_servico) REFERENCES servico(id_servico),
    FOREIGN KEY (id_funcionario_registro) REFERENCES funcionario(id_funcionario),
    FOREIGN KEY (id_funcionario_execucao) REFERENCES funcionario(id_funcionario)
);

CREATE TABLE produto (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    categoria VARCHAR(50) NOT NULL,
    marca VARCHAR(50),
    preco_venda DECIMAL(10,2) NOT NULL,
    quantidade_estoque INT NOT NULL DEFAULT 0,
    data_validade DATE,
    status VARCHAR(20) NOT NULL
);

CREATE TABLE fornecedor (
    id_fornecedor INT AUTO_INCREMENT PRIMARY KEY,
    razao_social VARCHAR(120) NOT NULL,
    nome_fantasia VARCHAR(120),
    cnpj VARCHAR(18) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    email VARCHAR(100),
    representante VARCHAR(100),
    status VARCHAR(20) NOT NULL
);

CREATE TABLE venda (
    id_venda INT AUTO_INCREMENT PRIMARY KEY,
    data_venda DATE NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    status_venda VARCHAR(30) NOT NULL,
    observacoes TEXT,
    id_cliente INT NOT NULL,
    id_funcionario INT NOT NULL,

    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
    FOREIGN KEY (id_funcionario) REFERENCES funcionario(id_funcionario)
);

CREATE TABLE item_venda (
    id_item_venda INT AUTO_INCREMENT PRIMARY KEY,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    custo_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    lucro_item DECIMAL(10,2),
    id_venda INT NOT NULL,
    id_produto INT NOT NULL,

    FOREIGN KEY (id_venda) REFERENCES venda(id_venda),
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);

CREATE TABLE pagamento (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    data_pagamento DATE,
    valor_pago DECIMAL(10,2) NOT NULL,
    forma_pagamento VARCHAR(30) NOT NULL,
    status_pagamento VARCHAR(30) NOT NULL,
    observacoes TEXT,
    id_agendamento INT,
    id_venda INT,

    FOREIGN KEY (id_agendamento) REFERENCES agendamento(id_agendamento),
    FOREIGN KEY (id_venda) REFERENCES venda(id_venda),

    CHECK (
        (id_agendamento IS NOT NULL AND id_venda IS NULL)
        OR
        (id_agendamento IS NULL AND id_venda IS NOT NULL)
    )
);

CREATE TABLE fornecimento (
    id_fornecimento INT AUTO_INCREMENT PRIMARY KEY,
    preco_custo_atual DECIMAL(10,2) NOT NULL,
    prazo_entrega_estimado INT,
    status VARCHAR(20) NOT NULL,
    id_fornecedor INT NOT NULL,
    id_produto INT NOT NULL,

    FOREIGN KEY (id_fornecedor) REFERENCES fornecedor(id_fornecedor),
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);

CREATE TABLE pedido_compra (
    id_pedido_compra INT AUTO_INCREMENT PRIMARY KEY,
    data_pedido DATE NOT NULL,
    data_prevista_entrega DATE,
    data_recebimento DATE,
    valor_total DECIMAL(10,2),
    status_pedido VARCHAR(30) NOT NULL,
    observacoes TEXT,
    id_fornecedor INT NOT NULL,
    id_funcionario INT NOT NULL,

    FOREIGN KEY (id_fornecedor) REFERENCES fornecedor(id_fornecedor),
    FOREIGN KEY (id_funcionario) REFERENCES funcionario(id_funcionario)
);

CREATE TABLE item_pedido_compra (
    id_item_pedido_compra INT AUTO_INCREMENT PRIMARY KEY,
    quantidade INT NOT NULL,
    preco_custo_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    id_pedido_compra INT NOT NULL,
    id_produto INT NOT NULL,

    FOREIGN KEY (id_pedido_compra) REFERENCES pedido_compra(id_pedido_compra),
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);

ALTER TABLE cliente
ADD COLUMN data_cadastro DATE NOT NULL;

ALTER TABLE produto
ADD COLUMN codigo_barras VARCHAR(50) UNIQUE;

ALTER TABLE funcionario
ADD COLUMN data_demissao DATE NULL;

INSERT INTO endereco (rua, numero, bairro, cidade, estado, cep, complemento) VALUES
('Rua das Flores', '120', 'Centro', 'São Paulo', 'SP', '01000-000', 'Apartamento 12'),
('Av. Paulista', '500', 'Bela Vista', 'São Paulo', 'SP', '01310-100', NULL),
('Rua Verde', '45', 'Jardins', 'São Paulo', 'SP', '01420-000', 'Casa');

INSERT INTO cliente (nome, cpf, telefone, email, observacoes, id_endereco, data_cadastro) VALUES
('Felipe Theodoro', '111.111.111-11', '(11)99999-1111', 'felipe@email.com', 'Cliente frequente', 1, '2026-05-08'),
('Guilherme Pontes', '222.222.222-22', '(11)98888-2222', 'guilherme@email.com', NULL, 2, '2026-05-08'),
('Carlos Lima', '333.333.333-33', '(11)97777-3333', 'carlos@email.com', 'Prefere contato via WhatsApp', 3, '2026-05-08');

INSERT INTO funcionario (nome, cpf, telefone, email, cargo, data_admissao, status, id_endereco, data_demissao) VALUES
('Ana Paula', '444.444.444-44', '(11)96666-4444', 'ana@petshop.com', 'Veterinaria', '2024-01-10', 'Ativo', 1, NULL),
('Bruno Silva', '555.555.555-55', '(11)95555-5555', 'bruno@petshop.com', 'Atendente', '2023-05-20', 'Ativo', 2, NULL),
('Camila Rocha', '666.666.666-66', '(11)94444-6666', 'camila@petshop.com', 'Tosadora', '2022-11-15', 'Ativo', 3, NULL);

INSERT INTO pet (nome, especie, raca, sexo, data_nascimento, porte, peso, cor, observacoes, id_cliente) VALUES
('Rex', 'Cachorro', 'Labrador', 'Macho', '2020-03-10', 'Grande', 28.50, 'Amarelo', 'Muito agitado', 1),
('Luna', 'Gato', 'Siamês', 'Femea', '2021-07-15', 'Pequeno', 4.20, 'Branco', NULL, 2),
('Thor', 'Cachorro', 'Poodle', 'Macho', '2019-01-22', 'Medio', 12.00, 'Preto', 'Alergia a shampoo', 3);

INSERT INTO servico (nome, descricao, preco, duracao_estimada, ativo) VALUES
('Banho', 'Banho completo para pets', 80.00, '01:00:00', TRUE),
('Tosa', 'Tosa higiênica', 60.00, '00:45:00', TRUE),
('Consulta Veterinaria', 'Consulta clínica geral', 150.00, '00:30:00', TRUE);

INSERT INTO agendamento (
data_agendamento, horario_agendamento, status, observacoes, valor_final,
id_pet, id_servico, id_funcionario_registro, id_funcionario_execucao
) VALUES
('2026-05-10', '14:00:00', 'Agendado', 'Cliente pediu cuidado com alergia', 80.00, 1, 1, 2, 3),
('2026-05-11', '10:00:00', 'Concluido', NULL, 60.00, 2, 2, 2, 3),
('2026-05-12', '16:30:00', 'Agendado', 'Consulta de rotina', 150.00, 3, 3, 2, 1);

INSERT INTO produto (
nome, descricao, categoria, marca, preco_venda,
quantidade_estoque, data_validade, status, codigo_barras
) VALUES
('Ração Premium', 'Ração para cães adultos', 'Racao', 'Golden', 120.00, 20, '2027-01-01', 'Ativo', '7891000000011'),
('Coleira Azul', 'Coleira tamanho médio', 'Acessorio', 'PetSafe', 35.00, 15, NULL, 'Ativo', '7891000000028'),
('Petisco Natural', 'Petisco saudável', 'Petisco', 'DogLife', 18.50, 50, '2026-12-01', 'Ativo', '7891000000035');

INSERT INTO fornecedor (
razao_social, nome_fantasia, cnpj, telefone,
email, representante, status
) VALUES
('Distribuidora Animal LTDA', 'Animal Distribuidora', '11.111.111/0001-11', '(11)90000-1111', 'contato@animal.com', 'Ricardo', 'Ativo'),
('Pet Food Brasil LTDA', 'Pet Food', '22.222.222/0001-22', '(11)90000-2222', 'vendas@petfood.com', 'Fernanda', 'Ativo'),
('Acessorios Pet SA', 'Pet Luxo', '33.333.333/0001-33', '(11)90000-3333', 'suporte@petluxo.com', 'Marcos', 'Ativo');

INSERT INTO venda (
data_venda, valor_total, status_venda,
observacoes, id_cliente, id_funcionario
) VALUES
('2026-05-08', 155.00, 'Concluida', NULL, 1, 2),
('2026-05-08', 35.00, 'Concluida', 'Pagamento em PIX', 2, 2),
('2026-05-09', 18.50, 'Pendente', NULL, 3, 2);

INSERT INTO item_venda (
quantidade, preco_unitario, custo_unitario,
subtotal, lucro_item, id_venda, id_produto
) VALUES
(1, 120.00, 80.00, 120.00, 40.00, 1, 1),
(1, 35.00, 15.00, 35.00, 20.00, 2, 2),
(1, 18.50, 8.00, 18.50, 10.50, 3, 3);

INSERT INTO pagamento (
data_pagamento, valor_pago, forma_pagamento,
status_pagamento, observacoes, id_agendamento, id_venda
) VALUES
('2026-05-08', 155.00, 'Cartao', 'Pago', NULL, NULL, 1),
('2026-05-08', 35.00, 'PIX', 'Pago', NULL, NULL, 2),
('2026-05-10', 80.00, 'Dinheiro', 'Pago', 'Pagamento do banho', 1, NULL);

INSERT INTO fornecimento (
preco_custo_atual, prazo_entrega_estimado,
status, id_fornecedor, id_produto
) VALUES
(80.00, 5, 'Ativo', 1, 1),
(15.00, 3, 'Ativo', 3, 2),
(8.00, 7, 'Ativo', 2, 3);

INSERT INTO pedido_compra (
data_pedido, data_prevista_entrega, data_recebimento,
valor_total, status_pedido, observacoes,
id_fornecedor, id_funcionario
) VALUES
('2026-05-01', '2026-05-05', '2026-05-05', 800.00, 'Recebido', NULL, 1, 2),
('2026-05-03', '2026-05-07', NULL, 300.00, 'Em transporte', NULL, 2, 2),
('2026-05-04', '2026-05-08', NULL, 150.00, 'Pendente', 'Urgente', 3, 2);

INSERT INTO item_pedido_compra (
quantidade, preco_custo_unitario,
subtotal, id_pedido_compra, id_produto
) VALUES
(10, 80.00, 800.00, 1, 1),
(20, 15.00, 300.00, 2, 2),
(15, 10.00, 150.00, 3, 3);

SELECT * FROM cliente;

SELECT * FROM pet;

SELECT nome, telefone
FROM cliente;

SELECT nome, especie, raca
FROM pet
WHERE especie = 'Cachorro';

SELECT nome, preco_venda
FROM produto
WHERE preco_venda > 50;

SELECT data_venda, valor_total
FROM venda
WHERE status_venda = 'Concluida';

SELECT nome, preco
FROM servico;

SELECT *
FROM agendamento
WHERE status = 'Agendado';

DELETE FROM item_venda
WHERE id_item_venda = 3;

DELETE FROM pagamento
WHERE id_pagamento = 2;

DELETE FROM item_pedido_compra
WHERE id_item_pedido_compra = 3;

DELETE FROM fornecimento
WHERE id_fornecimento = 3;

DELETE FROM agendamento
WHERE id_agendamento = 2;

DELETE FROM produto
WHERE id_produto = 3;

DELETE FROM venda
WHERE id_venda = 3;

INSERT INTO produto (
id_produto, nome, descricao, categoria, marca, preco_venda,
quantidade_estoque, status, codigo_barras
) VALUES
(3, 'Petisco Natural', 'Petisco saudável', 'Petisco', 'DogLife', 18.50, 50, 'Ativo', '7891000000035');

INSERT INTO agendamento (
id_agendamento, data_agendamento, horario_agendamento, status, observacoes, valor_final,
id_pet, id_servico, id_funcionario_registro, id_funcionario_execucao
) VALUES
(2, '2026-05-11', '10:00:00', 'Concluido', NULL, 60.00, 2, 2, 2, 3);

INSERT INTO venda (
id_venda, data_venda, valor_total, status_venda,
observacoes, id_cliente, id_funcionario
) VALUES
(3, '2026-05-09', 18.50, 'Pendente', NULL, 3, 2);

INSERT INTO item_venda (
id_item_venda, quantidade, preco_unitario, custo_unitario,
subtotal, lucro_item, id_venda, id_produto
) VALUES
(3, 1, 18.50, 8.00, 18.50, 10.50, 3, 3);

INSERT INTO pagamento (
id_pagamento, data_pagamento, valor_pago, forma_pagamento,
status_pagamento, observacoes, id_agendamento, id_venda
) VALUES
(2, '2026-05-08', 35.00, 'PIX', 'Pago', NULL, NULL, 2);

INSERT INTO fornecimento (
id_fornecimento, preco_custo_atual, prazo_entrega_estimado,
status, id_fornecedor, id_produto
) VALUES
(3, 8.00, 7, 'Ativo', 2, 3);

INSERT INTO item_pedido_compra (
id_item_pedido_compra, quantidade, preco_custo_unitario,
subtotal, id_pedido_compra, id_produto
) VALUES
(3, 15, 10.00, 150.00, 3, 3);

ALTER TABLE pet
ADD COLUMN alergias TEXT;

UPDATE pet
SET alergias = 'Alergia a shampoo'
WHERE id_pet = 1;

UPDATE pet
SET alergias = 'Alergia a frango'
WHERE id_pet = 2;

UPDATE pet
SET alergias = 'Alergia a produtos de limpeza'
WHERE id_pet = 3;

ALTER TABLE servico
RENAME TO servicos;

ALTER TABLE produto
DROP COLUMN data_validade;

SELECT cliente.nome, servicos.nome
FROM cliente
CROSS JOIN servicos;

SELECT funcionario.nome, produto.nome
FROM funcionario
CROSS JOIN produto;

SELECT pet.nome, servicos.nome
FROM pet
CROSS JOIN servicos;

SELECT fornecedor.nome_fantasia, produto.nome
FROM fornecedor
CROSS JOIN produto;

SELECT cliente.nome, funcionario.nome
FROM cliente
CROSS JOIN funcionario;

SELECT cliente.nome, servicos.nome
FROM cliente
CROSS JOIN servicos
WHERE servicos.preco > 70;

SELECT funcionario.nome, produto.nome
FROM funcionario
CROSS JOIN produto
WHERE produto.quantidade_estoque > 10;

SELECT pet.nome, servicos.nome
FROM pet
CROSS JOIN servicos
WHERE pet.especie = 'Cachorro';

SELECT fornecedor.nome_fantasia, produto.nome
FROM fornecedor
CROSS JOIN produto
WHERE produto.preco_venda < 50;

SELECT cliente.nome, funcionario.nome
FROM cliente
CROSS JOIN funcionario
WHERE funcionario.cargo = 'Atendente';

SELECT * FROM cliente;
SELECT * FROM pet;

SELECT A.nome AS cliente, B.nome AS pet
FROM cliente A
INNER JOIN pet B
ON A.id_cliente = B.id_cliente;


SELECT * FROM cliente;
SELECT * FROM venda;

SELECT A.nome AS cliente, B.valor_total
FROM cliente A
LEFT JOIN venda B
ON A.id_cliente = B.id_cliente;


SELECT * FROM funcionario;
SELECT * FROM venda;

SELECT A.nome AS funcionario, B.valor_total
FROM funcionario A
RIGHT JOIN venda B
ON A.id_funcionario = B.id_funcionario;


SELECT * FROM produto;
SELECT * FROM item_venda;

SELECT A.nome AS produto, B.quantidade
FROM produto A
INNER JOIN item_venda B
ON A.id_produto = B.id_produto;


SELECT * FROM fornecedor;
SELECT * FROM pedido_compra;

SELECT A.nome_fantasia AS fornecedor, B.valor_total
FROM fornecedor A
LEFT JOIN pedido_compra B
ON A.id_fornecedor = B.id_fornecedor;


SELECT * FROM pet;
SELECT * FROM agendamento;

SELECT A.nome AS pet, B.data_agendamento
FROM pet A
RIGHT JOIN agendamento B
ON A.id_pet = B.id_pet;

CREATE USER 'admin_petshop'@'localhost' IDENTIFIED BY 'Admin@123';
GRANT ALL PRIVILEGES ON petshop_db.* TO 'admin_petshop'@'localhost';


CREATE USER 'consulta_petshop'@'localhost' IDENTIFIED BY 'Consulta@123';
GRANT SELECT ON petshop_db.cliente TO 'consulta_petshop'@'localhost';
GRANT SELECT ON petshop_db.pet TO 'consulta_petshop'@'localhost';
GRANT SELECT ON petshop_db.servicos TO 'consulta_petshop'@'localhost';
GRANT SELECT ON petshop_db.produto TO 'consulta_petshop'@'localhost';


CREATE USER 'atendente_petshop'@'localhost' IDENTIFIED BY 'Atendente@123';
GRANT SELECT, INSERT, UPDATE ON petshop_db.cliente TO 'atendente_petshop'@'localhost';
GRANT SELECT, INSERT, UPDATE ON petshop_db.pet TO 'atendente_petshop'@'localhost';
GRANT SELECT, INSERT, UPDATE ON petshop_db.agendamento TO 'atendente_petshop'@'localhost';
GRANT SELECT, INSERT ON petshop_db.venda TO 'atendente_petshop'@'localhost';
GRANT SELECT, INSERT ON petshop_db.item_venda TO 'atendente_petshop'@'localhost';
GRANT SELECT, INSERT ON petshop_db.pagamento TO 'atendente_petshop'@'localhost';


CREATE USER 'estoque_petshop'@'localhost' IDENTIFIED BY 'Estoque@123';
GRANT SELECT, INSERT, UPDATE, DELETE ON petshop_db.produto TO 'estoque_petshop'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON petshop_db.fornecedor TO 'estoque_petshop'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON petshop_db.fornecimento TO 'estoque_petshop'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON petshop_db.pedido_compra TO 'estoque_petshop'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON petshop_db.item_pedido_compra TO 'estoque_petshop'@'localhost';


CREATE USER 'financeiro_petshop'@'localhost' IDENTIFIED BY 'Financeiro@123';
GRANT SELECT ON petshop_db.cliente TO 'financeiro_petshop'@'localhost';
GRANT SELECT ON petshop_db.venda TO 'financeiro_petshop'@'localhost';
GRANT SELECT ON petshop_db.agendamento TO 'financeiro_petshop'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON petshop_db.pagamento TO 'financeiro_petshop'@'localhost';

FLUSH PRIVILEGES;

SHOW GRANTS FOR 'admin_petshop'@'localhost';

SHOW GRANTS FOR 'consulta_petshop'@'localhost';

SHOW GRANTS FOR 'atendente_petshop'@'localhost';

SHOW GRANTS FOR 'estoque_petshop'@'localhost';

SHOW GRANTS FOR 'financeiro_petshop'@'localhost';

REVOKE ALL PRIVILEGES ON petshop_db.* 
FROM 'admin_petshop'@'localhost';

REVOKE SELECT ON petshop_db.cliente 
FROM 'consulta_petshop'@'localhost';

REVOKE SELECT ON petshop_db.pet 
FROM 'consulta_petshop'@'localhost';

REVOKE SELECT ON petshop_db.servicos 
FROM 'consulta_petshop'@'localhost';

REVOKE SELECT ON petshop_db.produto 
FROM 'consulta_petshop'@'localhost';

REVOKE SELECT, INSERT, UPDATE ON petshop_db.cliente 
FROM 'atendente_petshop'@'localhost';

REVOKE SELECT, INSERT, UPDATE ON petshop_db.pet 
FROM 'atendente_petshop'@'localhost';

REVOKE SELECT, INSERT, UPDATE ON petshop_db.agendamento 
FROM 'atendente_petshop'@'localhost';

REVOKE SELECT, INSERT ON petshop_db.venda 
FROM 'atendente_petshop'@'localhost';

REVOKE SELECT, INSERT ON petshop_db.item_venda 
FROM 'atendente_petshop'@'localhost';

REVOKE SELECT, INSERT ON petshop_db.pagamento 
FROM 'atendente_petshop'@'localhost';

REVOKE SELECT, INSERT, UPDATE, DELETE ON petshop_db.produto 
FROM 'estoque_petshop'@'localhost';

REVOKE SELECT, INSERT, UPDATE, DELETE ON petshop_db.fornecedor 
FROM 'estoque_petshop'@'localhost';

REVOKE SELECT, INSERT, UPDATE, DELETE ON petshop_db.fornecimento 
FROM 'estoque_petshop'@'localhost';

REVOKE SELECT, INSERT, UPDATE, DELETE ON petshop_db.pedido_compra 
FROM 'estoque_petshop'@'localhost';

REVOKE SELECT, INSERT, UPDATE, DELETE ON petshop_db.item_pedido_compra 
FROM 'estoque_petshop'@'localhost';

REVOKE SELECT ON petshop_db.cliente 
FROM 'financeiro_petshop'@'localhost';

REVOKE SELECT ON petshop_db.venda 
FROM 'financeiro_petshop'@'localhost';

REVOKE SELECT ON petshop_db.agendamento 
FROM 'financeiro_petshop'@'localhost';

REVOKE SELECT, INSERT, UPDATE, DELETE ON petshop_db.pagamento 
FROM 'financeiro_petshop'@'localhost';

FLUSH PRIVILEGES;

SET autocommit = 0;
SELECT @@autocommit;

START TRANSACTION;

UPDATE produto
SET quantidade_estoque = quantidade_estoque - 1
WHERE id_produto = 1;

COMMIT;

DELIMITER //

CREATE PROCEDURE listar_clientes()
BEGIN
    SELECT * FROM cliente;
END //

DELIMITER ;

CALL listar_clientes();

DELIMITER //

CREATE FUNCTION calcular_lucro(
    preco DECIMAL(10,2),
    custo DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN preco - custo;
END //

DELIMITER ;

SELECT calcular_lucro(120.00, 80.00) AS lucro_unitario;

INSERT INTO item_venda (
quantidade, preco_unitario, custo_unitario,
subtotal, lucro_item, id_venda, id_produto
) VALUES (
1, 35.00, 15.00, 35.00, calcular_lucro(35.00, 15.00), 1, 2
);

CREATE TABLE log_preco_venda (
    id_log INT AUTO_INCREMENT PRIMARY KEY,
    id_produto INT,
    preco_venda_antigo DECIMAL(10,2),
    preco_venda_novo DECIMAL(10,2)
);

DELIMITER //

CREATE TRIGGER LogAlteracaoPreco
AFTER UPDATE ON produto
FOR EACH ROW
BEGIN
    IF OLD.preco_venda <> NEW.preco_venda THEN
        INSERT INTO log_preco_venda (id_produto, preco_venda_antigo, preco_venda_novo)
        VALUES (OLD.id_produto, OLD.preco_venda, NEW.preco_venda);
    END IF;
END //

DELIMITER ;

UPDATE produto
SET preco_venda = preco_venda * 1.10
WHERE id_produto = 2;

SELECT * FROM log_preco_venda;

SET GLOBAL event_scheduler = ON;
SELECT @@event_scheduler;

CREATE EVENT limpar_agendamentos_cancelados
ON SCHEDULE EVERY 30 DAY
DO
DELETE FROM agendamento
WHERE status = 'Cancelado';

CREATE VIEW vw_clientes_pets AS
SELECT
    cliente.nome AS cliente,
    pet.nome AS pet,
    pet.especie
FROM cliente
INNER JOIN pet
ON cliente.id_cliente = pet.id_cliente;

SELECT * FROM vw_clientes_pets;

CREATE VIEW vw_vendas_funcionarios AS
SELECT
    funcionario.nome AS funcionario,
    venda.id_venda,
    venda.valor_total
FROM funcionario
INNER JOIN venda
ON funcionario.id_funcionario = venda.id_funcionario;

SELECT * FROM vw_vendas_funcionarios;

START TRANSACTION;

UPDATE produto
SET quantidade_estoque = quantidade_estoque - 2
WHERE id_produto = 1;

COMMIT;

SELECT 
id_produto,
nome,
quantidade_estoque
FROM produto
WHERE id_produto = 1;

SHOW EVENTS FROM petshop_db;

SHOW TRIGGERS FROM petshop_db;