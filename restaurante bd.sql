-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: sql204.infinityfree.com
-- Tempo de geração: 18/12/2025 às 17:13
-- Versão do servidor: 11.4.7-MariaDB
-- Versão do PHP: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `if0_40592622_senai`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `alimentos`
--

CREATE TABLE `alimentos` (
  `id` int(11) NOT NULL,
  `alimentos` varchar(50) DEFAULT NULL,
  `cardapio_especial` tinyint(1) DEFAULT NULL,
  `cardapio_especial_id` int(11) DEFAULT NULL,
  `preco` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `alimentos`
--

INSERT INTO `alimentos` (`id`, `alimentos`, `cardapio_especial`, `cardapio_especial_id`, `preco`) VALUES
(1, 'Hambúrguer Clássico', 0, NULL, 25),
(2, 'Cheeseburger', 0, NULL, 28),
(3, 'Batata Frita Pequena', 0, NULL, 12),
(4, 'Batata Frita Grande', 0, NULL, 18),
(5, 'Refrigerante Lata', 0, NULL, 7),
(6, 'Milkshake Chocolate', 0, NULL, 15),
(7, 'Chicken Nuggets 6 unidades', 0, NULL, 20),
(8, 'Salada Caesar', 0, NULL, 22),
(9, 'Hot Dog Tradicional', 0, NULL, 18),
(10, 'Hambúrguer Veggie', 0, NULL, 27),
(11, 'Mega Burger Natalino', 1, 1, 35),
(12, 'Combo Aniversário da Loja', 1, 2, 40),
(13, 'Mini Burgers Festival', 1, 3, 30),
(14, 'Milkshake Dia das Mães', 1, 4, 20),
(15, 'Combo Verão Refrescante', 1, 5, 38),
(16, 'Hambúrguer Gourmet Noite Especial', 1, 6, 45),
(17, 'Batata Fantasma Halloween', 1, 7, 22);

-- --------------------------------------------------------

--
-- Estrutura para tabela `cardapio`
--

CREATE TABLE `cardapio` (
  `id` int(11) NOT NULL,
  `tipo` varchar(50) DEFAULT NULL,
  `horario_inicio` time DEFAULT NULL,
  `horario_fim` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `cardapio`
--

INSERT INTO `cardapio` (`id`, `tipo`, `horario_inicio`, `horario_fim`) VALUES
(1, 'Café da Manhã', '06:00:00', '10:00:00'),
(2, 'Almoço', '11:00:00', '14:00:00'),
(3, 'Janta', '18:00:00', '21:00:00');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cardapio_promocional`
--

CREATE TABLE `cardapio_promocional` (
  `id` int(11) NOT NULL,
  `nome` varchar(50) DEFAULT NULL,
  `data_inicio` date DEFAULT NULL,
  `data_fim` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `cardapio_promocional`
--

INSERT INTO `cardapio_promocional` (`id`, `nome`, `data_inicio`, `data_fim`) VALUES
(1, 'Especial de Natal', '2025-12-01', '2025-12-25'),
(2, 'Aniversário da Loja', '2025-03-10', '2025-03-15'),
(3, 'Festival de Hambúrgueres', '2025-07-01', '2025-07-07'),
(4, 'Promoção Dia das Mães', '2025-05-05', '2025-05-12'),
(5, 'Combo Verão Refrescante', '2025-01-10', '2025-02-10'),
(6, 'Noite do Hambúrguer Gourmet', '2025-09-01', '2025-09-05'),
(7, 'Especial de Halloween', '2025-10-25', '2025-10-31');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cargo`
--

CREATE TABLE `cargo` (
  `id` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `salario` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `cargo`
--

INSERT INTO `cargo` (`id`, `nome`, `salario`) VALUES
(1, 'Gerente', 4500),
(2, 'Atendente', 1800),
(3, 'Cozinheiro', 2200),
(4, 'faxineiro', 1900);

-- --------------------------------------------------------

--
-- Estrutura para tabela `cliente`
--

CREATE TABLE `cliente` (
  `id` int(11) NOT NULL,
  `nome` varchar(200) NOT NULL,
  `endereco` varchar(200) NOT NULL,
  `cep` varchar(8) NOT NULL,
  `estado` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `telefone` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `cliente`
--

INSERT INTO `cliente` (`id`, `nome`, `endereco`, `cep`, `estado`, `email`, `telefone`) VALUES
(1, 'João Silva', 'Rua das Flores, 120', '01001000', 'SP', 'joao.silva1@email.com', '11987654321'),
(2, 'Maria Oliveira', 'Av. Brasil, 450', '20040002', 'RJ', 'maria.oliveira2@email.com', '21988776655'),
(3, 'Pedro Santos', 'Rua Amapá, 50', '69005010', 'AM', 'pedro.santos3@email.com', '92999887766'),
(4, 'Ana Costa', 'Rua Verde, 88', '30140071', 'MG', 'ana.costa4@email.com', '31988775544'),
(5, 'Lucas Pereira', 'Av. Paulista, 1000', '01311000', 'SP', 'lucas.pereira5@email.com', '11966554433'),
(6, 'Beatriz Rocha', 'Rua das Acácias, 12', '88015020', 'SC', 'beatriz.rocha6@email.com', '48977665544'),
(7, 'Ricardo Mendes', 'Rua Rio Branco, 98', '80010020', 'PR', 'ricardo.mendes7@email.com', '41988997766'),
(8, 'Sofia Martins', 'Rua do Sol, 15', '79002200', 'MS', 'sofia.martins8@email.com', '67988776655'),
(9, 'Paulo Henrique', 'Travessa Azul, 33', '66020010', 'PA', 'paulo.henrique9@email.com', '91999887755'),
(10, 'Camila Souza', 'Rua Bahia, 22', '40020030', 'BA', 'camila.souza10@email.com', '71988776644'),
(11, 'Gustavo Almeida', 'Rua Goiás, 55', '74015010', 'GO', 'gustavo.almeida11@email.com', '62999887711'),
(12, 'Juliana Andrade', 'Rua Santos, 101', '57020500', 'AL', 'juliana.andrade12@email.com', '82988776622'),
(13, 'Fernando Lopes', 'Av. Beira Mar, 500', '60060010', 'CE', 'fernando.lopes13@email.com', '85977665544'),
(14, 'Larissa Ramos', 'Rua Pérola, 14', '69301010', 'RR', 'larissa.ramos14@email.com', '95988774411'),
(15, 'André Carvalho', 'Rua Ouro, 99', '69900010', 'AC', 'andre.carvalho15@email.com', '68999887722'),
(16, 'Carla Nunes', 'Rua das Rosas, 70', '79004020', 'MS', 'carla.nunes16@email.com', '67988771122'),
(17, 'Eduardo Vieira', 'Rua da Paz, 310', '76801010', 'RO', 'eduardo.vieira17@email.com', '69999885544'),
(18, 'Raquel Farias', 'Av. Central, 45', '65015010', 'MA', 'raquel.farias18@email.com', '98988772233'),
(19, 'Thiago Rezende', 'Rua Campo Belo, 17', '50030010', 'PE', 'thiago.rezende19@email.com', '81998877665'),
(20, 'Patrícia Gomes', 'Rua da Luz, 44', '49010020', 'SE', 'patricia.gomes20@email.com', '79988775522'),
(21, 'Marcos Dutra', 'Rua Primavera, 90', '01002000', 'SP', 'marcos.dutra21@email.com', '11988776622'),
(22, 'Helena Barros', 'Av. Atlântica, 550', '22021000', 'RJ', 'helena.barros22@email.com', '21999887744'),
(23, 'Rafael Reis', 'Rua Tupi, 140', '30130100', 'MG', 'rafael.reis23@email.com', '31988772244'),
(24, 'Jéssica Melo', 'Rua das Violetas, 33', '69020030', 'AM', 'jessica.melo24@email.com', '92988776611'),
(25, 'Felipe Azevedo', 'Rua Nova, 400', '80030000', 'PR', 'felipe.azevedo25@email.com', '41977665533'),
(26, 'Letícia Assis', 'Av. Central, 1010', '88045000', 'SC', 'leticia.assis26@email.com', '48999884433'),
(27, 'Mateus Braga', 'Rua Horizonte, 77', '57010510', 'AL', 'mateus.braga27@email.com', '82988776699'),
(28, 'Caroline Pires', 'Rua do Comércio, 12', '40040040', 'BA', 'caroline.pires28@email.com', '71999887700'),
(29, 'Adriano Tavares', 'Rua Bela Vista, 55', '49020020', 'SE', 'adriano.tavares29@email.com', '79988774455'),
(30, 'Isabela Monteiro', 'Rua Sol Nascente, 18', '69305050', 'RR', 'isabela.monteiro30@email.com', '95988776600'),
(31, 'Daniel Furtado', 'Rua Maranhão, 200', '65030010', 'MA', 'daniel.furtado31@email.com', '98999887733'),
(32, 'Viviane Sanches', 'Rua Copaíba, 66', '69912000', 'AC', 'viviane.sanches32@email.com', '68988775566'),
(33, 'Roberto Lima', 'Rua Amazonas, 780', '76820000', 'RO', 'roberto.lima33@email.com', '69999887799'),
(34, 'Tamara Duarte', 'Rua Estrela Guia, 44', '79006040', 'MS', 'tamara.duarte34@email.com', '67988770011'),
(35, 'Igor Ferreira', 'Rua das Américas, 350', '50045010', 'PE', 'igor.ferreira35@email.com', '81999887788'),
(36, 'Vanessa Morais', 'Av. Independência, 909', '66035010', 'PA', 'vanessa.morais36@email.com', '91977665588'),
(37, 'Diego Almeida', 'Rua Castelo, 61', '74025010', 'GO', 'diego.almeida37@email.com', '62988777655'),
(38, 'Evelyn Castro', 'Rua Cedro, 27', '21930010', 'RJ', 'evelyn.castro38@email.com', '21988779944'),
(39, 'Jonas Ribeiro', 'Rua Palmeira, 14', '30150720', 'MG', 'jonas.ribeiro39@email.com', '31999887755'),
(40, 'Claudia Mendes', 'Rua Girassol, 500', '01015010', 'SP', 'claudia.mendes40@email.com', '11988776610');

-- --------------------------------------------------------

--
-- Estrutura para tabela `escala`
--

CREATE TABLE `escala` (
  `numero_pedido` int(11) NOT NULL,
  `id_funcionario` int(11) DEFAULT NULL,
  `id_turno` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Despejando dados para a tabela `escala`
--

INSERT INTO `escala` (`numero_pedido`, `id_funcionario`, `id_turno`) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 1),
(5, 5, 2),
(6, 6, 3),
(7, 7, 1),
(8, 8, 2),
(9, 9, 3),
(10, 10, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `funcionarios`
--

CREATE TABLE `funcionarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(200) NOT NULL,
  `datanasciment` date NOT NULL,
  `email` varchar(200) NOT NULL,
  `telefone` varchar(11) NOT NULL,
  `id_cargo` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Despejando dados para a tabela `funcionarios`
--

INSERT INTO `funcionarios` (`id`, `nome`, `datanasciment`, `email`, `telefone`, `id_cargo`) VALUES
(1, 'Carlos Menezes', '1985-03-12', 'carlos.menezes@empresa.com', '11987654321', 1),
(2, 'Mariana Silva', '1998-08-25', 'mariana.silva@empresa.com', '11911223344', 2),
(3, 'João Pereira', '1995-11-03', 'joao.pereira@empresa.com', '11955667788', 3),
(4, 'Fernanda Souza', '2000-05-18', 'fernanda.souza@empresa.com', '21966778899', 2),
(5, 'Ricardo Alves', '1992-02-08', 'ricardo.alves@empresa.com', '11944556677', 3),
(6, 'Beatriz Carvalho', '1999-09-14', 'beatriz.carvalho@empresa.com', '21922334455', 2),
(7, 'Luiz Fernando', '1988-12-22', 'luiz.fernando@empresa.com', '11933445566', 3),
(8, 'Sofia Martins', '1997-04-09', 'sofia.martins@empresa.com', '31977889900', 2),
(9, 'Paulo Henrique', '1990-07-01', 'paulo.henrique@empresa.com', '41966554433', 3),
(10, 'Ana Bezerra', '1987-10-30', 'ana.bezerra@empresa.com', '11955443322', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `gerencia`
--

CREATE TABLE `gerencia` (
  `id` int(11) NOT NULL,
  `id_gerente` int(11) DEFAULT NULL,
  `orcamento_gerente` int(11) NOT NULL,
  `meta_gerente` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Despejando dados para a tabela `gerencia`
--

INSERT INTO `gerencia` (`id`, `id_gerente`, `orcamento_gerente`, `meta_gerente`) VALUES
(1, 1, 50000, 'Treinar funcionários e melhorar atendimento'),
(2, 10, 60000, 'Aumentar lucros e organizar promoções especiais');

-- --------------------------------------------------------

--
-- Estrutura para tabela `horas_extra`
--

CREATE TABLE `horas_extra` (
  `id` int(11) NOT NULL,
  `id_funcionario` int(11) NOT NULL,
  `horas_extras` int(11) NOT NULL,
  `cargo_id` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Despejando dados para a tabela `horas_extra`
--

INSERT INTO `horas_extra` (`id`, `id_funcionario`, `horas_extras`, `cargo_id`) VALUES
(1, 1, 5, 1),
(2, 2, 2, 2),
(3, 4, 3, 2),
(4, 6, 4, 2),
(5, 8, 1, 2),
(6, 10, 6, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedidos`
--

CREATE TABLE `pedidos` (
  `numero_pedido` int(11) NOT NULL,
  `id_funcionario` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `data_pedido` date NOT NULL,
  `id_alimento` int(11) NOT NULL,
  `quantidade_pedido` int(11) NOT NULL,
  `total_pedido` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Despejando dados para a tabela `pedidos`
--

INSERT INTO `pedidos` (`numero_pedido`, `id_funcionario`, `id_cliente`, `data_pedido`, `id_alimento`, `quantidade_pedido`, `total_pedido`) VALUES
(100, 10, 50, '2025-02-24', 17, 1, 22),
(99, 9, 49, '2025-02-23', 16, 1, 45),
(98, 8, 48, '2025-02-22', 15, 1, 38),
(97, 7, 47, '2025-02-21', 14, 2, 40),
(96, 6, 46, '2025-02-20', 9, 1, 18),
(95, 5, 45, '2025-02-19', 8, 1, 22),
(94, 4, 44, '2025-02-18', 7, 2, 40),
(93, 3, 43, '2025-02-17', 6, 1, 15),
(92, 2, 42, '2025-02-16', 5, 1, 7),
(91, 1, 41, '2025-02-15', 4, 1, 18),
(90, 10, 40, '2025-02-14', 13, 1, 30),
(89, 9, 39, '2025-02-13', 12, 2, 80),
(88, 8, 38, '2025-02-12', 11, 1, 35),
(87, 7, 37, '2025-02-11', 3, 2, 24),
(86, 6, 36, '2025-02-10', 2, 1, 28),
(85, 5, 35, '2025-02-09', 1, 3, 75),
(84, 4, 34, '2025-02-08', 17, 1, 22),
(83, 3, 33, '2025-02-07', 16, 2, 90),
(82, 2, 32, '2025-02-06', 10, 1, 27),
(81, 1, 31, '2025-02-05', 15, 1, 38),
(80, 10, 30, '2025-02-04', 14, 1, 20),
(79, 9, 29, '2025-02-03', 9, 2, 36),
(78, 8, 28, '2025-02-02', 8, 1, 22),
(77, 7, 27, '2025-02-01', 7, 1, 20),
(76, 6, 26, '2025-01-30', 6, 1, 15),
(75, 5, 25, '2025-01-29', 5, 2, 14),
(74, 4, 24, '2025-01-28', 4, 1, 18),
(73, 3, 23, '2025-01-27', 13, 2, 60),
(72, 2, 22, '2025-01-26', 12, 1, 40),
(71, 1, 21, '2025-01-25', 11, 2, 70),
(70, 10, 20, '2025-01-24', 3, 3, 36),
(69, 9, 19, '2025-01-23', 2, 1, 28),
(68, 8, 18, '2025-01-22', 1, 2, 50),
(67, 7, 17, '2025-01-21', 17, 1, 22),
(66, 6, 16, '2025-01-20', 16, 1, 45),
(65, 5, 15, '2025-01-19', 10, 1, 27),
(64, 4, 14, '2025-01-18', 15, 2, 76),
(63, 3, 13, '2025-01-17', 14, 1, 20),
(62, 2, 12, '2025-01-16', 9, 1, 18),
(61, 1, 11, '2025-01-15', 8, 1, 22),
(60, 10, 10, '2025-01-14', 7, 2, 40),
(59, 9, 9, '2025-01-13', 6, 1, 15),
(58, 8, 8, '2025-01-12', 5, 3, 21),
(57, 7, 7, '2025-01-11', 13, 1, 30),
(56, 6, 6, '2025-01-10', 4, 1, 18),
(55, 5, 5, '2025-01-09', 12, 2, 80),
(54, 4, 4, '2025-01-08', 11, 1, 35),
(53, 3, 3, '2025-01-07', 3, 1, 12),
(52, 2, 2, '2025-01-06', 2, 2, 56),
(51, 1, 1, '2025-01-05', 1, 1, 25);

-- --------------------------------------------------------

--
-- Estrutura para tabela `turnos`
--

CREATE TABLE `turnos` (
  `id` int(11) NOT NULL,
  `turno` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `turnos`
--

INSERT INTO `turnos` (`id`, `turno`) VALUES
(1, 'Manhã'),
(2, 'Tarde'),
(3, 'Noite');

--
-- Índices de tabelas apagadas
--

--
-- Índices de tabela `alimentos`
--
ALTER TABLE `alimentos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_itens_cardapios` (`cardapio_especial_id`);

--
-- Índices de tabela `cardapio`
--
ALTER TABLE `cardapio`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `cardapio_promocional`
--
ALTER TABLE `cardapio_promocional`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `cargo`
--
ALTER TABLE `cargo`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `escala`
--
ALTER TABLE `escala`
  ADD PRIMARY KEY (`numero_pedido`),
  ADD KEY `fk_id_funcionario_escala` (`id_funcionario`),
  ADD KEY `fk_turno_escala` (`id_turno`);

--
-- Índices de tabela `funcionarios`
--
ALTER TABLE `funcionarios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_funcionario_cargo` (`id_cargo`);

--
-- Índices de tabela `gerencia`
--
ALTER TABLE `gerencia`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_gerente_funcionarios` (`id_gerente`);

--
-- Índices de tabela `horas_extra`
--
ALTER TABLE `horas_extra`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_hr_cargo` (`cargo_id`),
  ADD KEY `fk_hr_func` (`id_funcionario`);

--
-- Índices de tabela `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`numero_pedido`),
  ADD KEY `fk_id_cliente_pedido` (`id_cliente`),
  ADD KEY `fk_id_funcionario_pedido` (`id_funcionario`),
  ADD KEY `fk_id_alimento_pedido` (`id_alimento`);

--
-- Índices de tabela `turnos`
--
ALTER TABLE `turnos`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de tabelas apagadas
--

--
-- AUTO_INCREMENT de tabela `alimentos`
--
ALTER TABLE `alimentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT de tabela `cardapio`
--
ALTER TABLE `cardapio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `cardapio_promocional`
--
ALTER TABLE `cardapio_promocional`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `cargo`
--
ALTER TABLE `cargo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `cliente`
--
ALTER TABLE `cliente`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT de tabela `escala`
--
ALTER TABLE `escala`
  MODIFY `numero_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `funcionarios`
--
ALTER TABLE `funcionarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `gerencia`
--
ALTER TABLE `gerencia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `horas_extra`
--
ALTER TABLE `horas_extra`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `numero_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT de tabela `turnos`
--
ALTER TABLE `turnos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restrições para dumps de tabelas
--

--
-- Restrições para tabelas `alimentos`
--
ALTER TABLE `alimentos`
  ADD CONSTRAINT `fk_itens_cardapios` FOREIGN KEY (`cardapio_especial_id`) REFERENCES `cardapio_promocional` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
