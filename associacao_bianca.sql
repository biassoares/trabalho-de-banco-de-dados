-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 05/09/2025 às 17:20
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `associacao_bianca`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `associados`
--

CREATE TABLE `associados` (
  `id_associado` int(11) NOT NULL,
  `nome_completo` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `cpf` varchar(11) NOT NULL,
  `cidade` varchar(255) NOT NULL,
  `comunidade` varchar(255) NOT NULL,
  `cep` varchar(8) NOT NULL,
  `data_associado` date NOT NULL,
  `telefone` varchar(15) NOT NULL,
  `profissao` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `associados`
--

INSERT INTO `associados` (`id_associado`, `nome_completo`, `email`, `cpf`, `cidade`, `comunidade`, `cep`, `data_associado`, `telefone`, `profissao`) VALUES
(1, 'bianca soares gonçalves', 'biancasoaresgonçalves13', '17097158638', 'Sao francisco', 'rural', '39300000', '2025-09-05', '38998757185', 'estudante'),
(2, 'alan dias pinto rocha', 'alan.7805999', '16498832690', 'sao francisco', 'rural', '39300000', '2025-09-05', '38999397832', 'estudante'),
(3, 'julia vitoria assis pereira', 'assispereirajuliavitoria', '16501277663', 'sao francisco', 'rural', '39300000', '2025-09-05', '38998229482', 'estudante'),
(4, 'ana luiza soares', 'analuiza244', '47689430248', 'sao francisco', 'rural', '39300000', '2025-09-05', '38995842940', 'estudante'),
(5, 'marcos antonio souza', 'marcaodopovo23', '16794567891', 'sao francisco', 'rural', '39300000', '2025-09-05', '38998252552', 'estudante');

-- --------------------------------------------------------

--
-- Estrutura para tabela `contribuicao`
--

CREATE TABLE `contribuicao` (
  `id_contribuicao` int(11) NOT NULL,
  `id_associado` int(11) NOT NULL,
  `data_vencimento` date NOT NULL,
  `valor_pago` decimal(10,2) NOT NULL,
  `mes_ano_referencia` varchar(7) NOT NULL,
  `pendencia` varchar(255) NOT NULL,
  `data_de_pagamento` date DEFAULT NULL,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `contribuicao`
--

INSERT INTO `contribuicao` (`id_contribuicao`, `id_associado`, `data_vencimento`, `valor_pago`, `mes_ano_referencia`, `pendencia`, `data_de_pagamento`, `status`) VALUES
(1, 1, '2025-09-03', 100.00, 'Janeiro', 'Nao ha', '2025-09-04', 'pago'),
(2, 2, '2025-09-03', 100.00, 'Janeiro', 'Nao ha', '2025-09-04', 'pago'),
(3, 3, '2025-09-03', 100.00, 'Janeiro', 'Nao ha', '2025-09-04', 'pago'),
(4, 4, '2025-09-03', 100.00, 'Janeiro', 'Nao ha', '2025-09-04', 'pago'),
(5, 5, '2025-09-03', 100.00, 'Janeiro', 'Nao ha', '2025-09-04', 'pago');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `associados`
--
ALTER TABLE `associados`
  ADD PRIMARY KEY (`id_associado`);

--
-- Índices de tabela `contribuicao`
--
ALTER TABLE `contribuicao`
  ADD PRIMARY KEY (`id_contribuicao`),
  ADD KEY `id_associado` (`id_associado`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `contribuicao`
--
ALTER TABLE `contribuicao`
  MODIFY `id_contribuicao` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `contribuicao`
--
ALTER TABLE `contribuicao`
  ADD CONSTRAINT `contribuicao_ibfk_1` FOREIGN KEY (`id_associado`) REFERENCES `associados` (`id_associado`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
