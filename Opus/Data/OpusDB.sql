-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Tempo de geração: 02/12/2026 às 13:11
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `OpusDB`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `autonomo`
--

CREATE TABLE `autonomo` (
  `aut_ID` int(11) NOT NULL,
  `aut_CNPJ` varchar(14) NOT NULL,
  `aut_email_corp` varchar(50) DEFAULT NULL,
  `aut_telefone_corp` varchar(13) DEFAULT NULL,
  `aut_descricao` varchar(200) NOT NULL,
  `aut_data_cadastro` date NOT NULL,
  `aut_status` tinyint(1) NOT NULL,
  `usu_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `autonomo_cidade`
--

CREATE TABLE `autonomo_cidade` (
  `cie_ID` int(11) NOT NULL,
  `cid_ID` int(11) NOT NULL,
  `aut_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `autonomo_servico`
--

CREATE TABLE `autonomo_servico` (
  `aus_ID` int(11) NOT NULL,
  `aut_ID` int(11) NOT NULL,
  `ser_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `avaliacao`
--

CREATE TABLE `avaliacao` (
  `ava_ID` int(11) NOT NULL,
  `ava_titulo` varchar(100) NOT NULL,
  `ava_descricao` varchar(300) NOT NULL,
  `ava_nota` int(1) NOT NULL,
  `usu_ID` int(11) NOT NULL,
  `aut_ID` int(11) NOT NULL,
  `cod_token` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `cidade`
--

CREATE TABLE `cidade` (
  `cid_ID` int(11) NOT NULL,
  `cid_nome` varchar(100) NOT NULL,
  `est_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `codigo_avaliacao`
--

CREATE TABLE `codigo_avaliacao` (
  `cod_ID` int(11) NOT NULL,
  `cod_token` int(6) NOT NULL,
  `cod_status` tinyint(1) NOT NULL,
  `cod_data_criacao` date NOT NULL,
  `aut_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `denuncia`
--

CREATE TABLE `denuncia` (
  `den_ID` int(11) NOT NULL,
  `den_titulo` varchar(50) NOT NULL,
  `den_descricao` varchar(400) NOT NULL,
  `den_categoria` int(11) NOT NULL,
  `den_status` tinyint(1) NOT NULL,
  `den_ID_denunciante` int(11) NOT NULL,
  `den_ID_denunciado` int(11) NOT NULL,
  `den_data_envio` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `estado`
--

CREATE TABLE `estado` (
  `est_ID` int(11) NOT NULL,
  `est_nome` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `foto_avaliacao`
--

CREATE TABLE `foto_avaliacao` (
  `fot_ID` int(11) NOT NULL,
  `fot_imagem` varchar(255) NOT NULL,
  `ava_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `foto_denuncia`
--

CREATE TABLE `foto_denuncia` (
  `fot_ID` int(11) NOT NULL,
  `fot_imagem` varchar(255) NOT NULL,
  `den_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `foto_portfolio`
--

CREATE TABLE `foto_portfolio` (
  `fot_ID` int(11) NOT NULL,
  `fot_imagem` varchar(255) NOT NULL,
  `por_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `mensagem`
--

CREATE TABLE `mensagem` (
  `men_ID` int(11) NOT NULL,
  `men_email` varchar(50) NOT NULL,
  `men_texto` varchar(300) NOT NULL,
  `men_data_envio` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `moderador`
--

CREATE TABLE `moderador` (
  `mod_ID` int(11) NOT NULL,
  `usu_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `portfolio`
--

CREATE TABLE `portfolio` (
  `por_ID` int(11) NOT NULL,
  `por_descricao` varchar(300) NOT NULL,
  `aut_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `servico`
--

CREATE TABLE `servico` (
  `ser_ID` int(11) NOT NULL,
  `ser_nome` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuario`
--

CREATE TABLE `usuario` (
  `usu_ID` int(11) NOT NULL,
  `usu_nome` varchar(150) NOT NULL,
  `usu_email` varchar(50) NOT NULL,
  `usu_telefone` varchar(13) NOT NULL,
  `usu_CPF` varchar(11) NOT NULL,
  `usu_senha` varchar(50) NOT NULL,
  `usu_imagem` varchar(255) NOT NULL,
  `usu_data_cadastro` date NOT NULL,
  `usu_status` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `autonomo`
--
ALTER TABLE `autonomo`
  ADD PRIMARY KEY (`aut_ID`),
  ADD KEY `fk_usu_aut` (`usu_ID`);

--
-- Índices de tabela `autonomo_cidade`
--
ALTER TABLE `autonomo_cidade`
  ADD PRIMARY KEY (`cie_ID`),
  ADD KEY `fk_cie_cid` (`cid_ID`),
  ADD KEY `fk_cie_aut` (`aut_ID`);

--
-- Índices de tabela `autonomo_servico`
--
ALTER TABLE `autonomo_servico`
  ADD PRIMARY KEY (`aus_ID`),
  ADD KEY `fk_p_aut` (`aut_ID`),
  ADD KEY `fk_p_ser` (`ser_ID`);

--
-- Índices de tabela `avaliacao`
--
ALTER TABLE `avaliacao`
  ADD PRIMARY KEY (`ava_ID`);

--
-- Índices de tabela `cidade`
--
ALTER TABLE `cidade`
  ADD PRIMARY KEY (`cid_ID`),
  ADD KEY `fk_cid_est` (`est_ID`);

--
-- Índices de tabela `codigo_avaliacao`
--
ALTER TABLE `codigo_avaliacao`
  ADD PRIMARY KEY (`cod_ID`),
  ADD KEY `fk_cod_aut` (`aut_ID`);

--
-- Índices de tabela `denuncia`
--
ALTER TABLE `denuncia`
  ADD PRIMARY KEY (`den_ID`);

--
-- Índices de tabela `estado`
--
ALTER TABLE `estado`
  ADD PRIMARY KEY (`est_ID`);

--
-- Índices de tabela `foto_avaliacao`
--
ALTER TABLE `foto_avaliacao`
  ADD PRIMARY KEY (`fot_ID`),
  ADD KEY `fk_fot_ava` (`ava_ID`);

--
-- Índices de tabela `foto_denuncia`
--
ALTER TABLE `foto_denuncia`
  ADD PRIMARY KEY (`fot_ID`),
  ADD KEY `fk_fot_den` (`den_ID`);

--
-- Índices de tabela `foto_portfolio`
--
ALTER TABLE `foto_portfolio`
  ADD PRIMARY KEY (`fot_ID`),
  ADD KEY `fk_fot_por` (`por_ID`);

--
-- Índices de tabela `mensagem`
--
ALTER TABLE `mensagem`
  ADD PRIMARY KEY (`men_ID`);

--
-- Índices de tabela `moderador`
--
ALTER TABLE `moderador`
  ADD PRIMARY KEY (`mod_ID`),
  ADD KEY `fk_usu_mod` (`usu_ID`);

--
-- Índices de tabela `portfolio`
--
ALTER TABLE `portfolio`
  ADD PRIMARY KEY (`por_ID`),
  ADD KEY `fk_por_aut` (`aut_ID`);

--
-- Índices de tabela `servico`
--
ALTER TABLE `servico`
  ADD PRIMARY KEY (`ser_ID`);

--
-- Índices de tabela `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`usu_ID`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `autonomo`
--
ALTER TABLE `autonomo`
  MODIFY `aut_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `autonomo_cidade`
--
ALTER TABLE `autonomo_cidade`
  MODIFY `cie_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `autonomo_servico`
--
ALTER TABLE `autonomo_servico`
  MODIFY `aus_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `avaliacao`
--
ALTER TABLE `avaliacao`
  MODIFY `ava_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `cidade`
--
ALTER TABLE `cidade`
  MODIFY `cid_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `codigo_avaliacao`
--
ALTER TABLE `codigo_avaliacao`
  MODIFY `cod_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `denuncia`
--
ALTER TABLE `denuncia`
  MODIFY `den_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `estado`
--
ALTER TABLE `estado`
  MODIFY `est_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `foto_avaliacao`
--
ALTER TABLE `foto_avaliacao`
  MODIFY `fot_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `foto_denuncia`
--
ALTER TABLE `foto_denuncia`
  MODIFY `fot_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `foto_portfolio`
--
ALTER TABLE `foto_portfolio`
  MODIFY `fot_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `mensagem`
--
ALTER TABLE `mensagem`
  MODIFY `men_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `moderador`
--
ALTER TABLE `moderador`
  MODIFY `mod_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `portfolio`
--
ALTER TABLE `portfolio`
  MODIFY `por_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `servico`
--
ALTER TABLE `servico`
  MODIFY `ser_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `usuario`
--
ALTER TABLE `usuario`
  MODIFY `usu_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `autonomo`
--
ALTER TABLE `autonomo`
  ADD CONSTRAINT `fk_usu_aut` FOREIGN KEY (`usu_ID`) REFERENCES `usuario` (`usu_ID`);

--
-- Restrições para tabelas `autonomo_cidade`
--
ALTER TABLE `autonomo_cidade`
  ADD CONSTRAINT `fk_cie_aut` FOREIGN KEY (`aut_ID`) REFERENCES `autonomo` (`aut_ID`),
  ADD CONSTRAINT `fk_cie_cid` FOREIGN KEY (`cid_ID`) REFERENCES `cidade` (`cid_ID`);

--
-- Restrições para tabelas `autonomo_servico`
--
ALTER TABLE `autonomo_servico`
  ADD CONSTRAINT `fk_p_aut` FOREIGN KEY (`aut_ID`) REFERENCES `autonomo` (`aut_ID`),
  ADD CONSTRAINT `fk_p_ser` FOREIGN KEY (`ser_ID`) REFERENCES `servico` (`ser_ID`);

--
-- Restrições para tabelas `cidade`
--
ALTER TABLE `cidade`
  ADD CONSTRAINT `fk_cid_est` FOREIGN KEY (`est_ID`) REFERENCES `estado` (`est_ID`);

--
-- Restrições para tabelas `codigo_avaliacao`
--
ALTER TABLE `codigo_avaliacao`
  ADD CONSTRAINT `fk_cod_aut` FOREIGN KEY (`aut_ID`) REFERENCES `autonomo` (`aut_ID`);

--
-- Restrições para tabelas `foto_avaliacao`
--
ALTER TABLE `foto_avaliacao`
  ADD CONSTRAINT `fk_fot_ava` FOREIGN KEY (`ava_ID`) REFERENCES `avaliacao` (`ava_ID`);

--
-- Restrições para tabelas `foto_denuncia`
--
ALTER TABLE `foto_denuncia`
  ADD CONSTRAINT `fk_fot_den` FOREIGN KEY (`den_ID`) REFERENCES `denuncia` (`den_ID`);

--
-- Restrições para tabelas `foto_portfolio`
--
ALTER TABLE `foto_portfolio`
  ADD CONSTRAINT `fk_fot_por` FOREIGN KEY (`por_ID`) REFERENCES `portfolio` (`por_ID`) ON DELETE CASCADE;

--
-- Restrições para tabelas `moderador`
--
ALTER TABLE `moderador`
  ADD CONSTRAINT `fk_usu_mod` FOREIGN KEY (`usu_ID`) REFERENCES `usuario` (`usu_ID`);

--
-- Restrições para tabelas `portfolio`
--
ALTER TABLE `portfolio`
  ADD CONSTRAINT `fk_por_aut` FOREIGN KEY (`aut_ID`) REFERENCES `autonomo` (`aut_ID`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
