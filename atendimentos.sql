-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 04, 2025 at 06:57 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `atendimentos`
--

-- --------------------------------------------------------

--
-- Table structure for table `atendimento`
--

CREATE TABLE `atendimento` (
  `idAtendimento` int(11) NOT NULL,
  `idFormaAtendimento` int(11) NOT NULL,
  `idPerguntaPublico` int(11) DEFAULT NULL,
  `idUsuario` int(11) NOT NULL,
  `dataCadastro` timestamp NOT NULL DEFAULT current_timestamp(),
  `ativo` enum('S','N') NOT NULL,
  `respostaAtendimento` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `formaatendimento`
--

CREATE TABLE `formaatendimento` (
  `idFormaAtendimento` int(11) NOT NULL,
  `idUsuario` int(11) NOT NULL,
  `nomeAtendimento` varchar(255) DEFAULT NULL,
  `dataCadastro` timestamp NOT NULL DEFAULT current_timestamp(),
  `ativo` enum('S','N') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `formaatendimento`
--

INSERT INTO `formaatendimento` (`idFormaAtendimento`, `idUsuario`, `nomeAtendimento`, `dataCadastro`, `ativo`) VALUES
(5, 76, 's', '2025-12-04 17:24:59', 'S');

-- --------------------------------------------------------

--
-- Table structure for table `perfil`
--

CREATE TABLE `perfil` (
  `idPerfil` int(11) NOT NULL,
  `nomePerfil` varchar(255) NOT NULL,
  `dataCadastro` timestamp NOT NULL DEFAULT current_timestamp(),
  `idUsuario` int(11) NOT NULL,
  `ativo` enum('S','N') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `perfilsessao`
--

CREATE TABLE `perfilsessao` (
  `idPerfil` int(11) NOT NULL,
  `idSessao` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `perguntapublico`
--

CREATE TABLE `perguntapublico` (
  `idPerguntaPublico` int(11) NOT NULL,
  `idPublico` int(11) NOT NULL,
  `idUsuario` int(11) NOT NULL,
  `descricaoPergunta` text NOT NULL,
  `dataCadastro` timestamp NOT NULL DEFAULT current_timestamp(),
  `ativo` enum('S','N') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `publico`
--

CREATE TABLE `publico` (
  `idPublico` int(11) NOT NULL,
  `idUsuario` int(11) NOT NULL,
  `nomePublico` varchar(255) NOT NULL,
  `dataCadastro` timestamp NOT NULL DEFAULT current_timestamp(),
  `ativo` enum('S','N') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessao`
--

CREATE TABLE `sessao` (
  `idSessao` int(11) NOT NULL,
  `nomeSessao` varchar(255) NOT NULL,
  `dataCadastro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `usuario`
--

CREATE TABLE `usuario` (
  `idUsuario` int(11) NOT NULL,
  `nomeUsuario` varchar(255) NOT NULL,
  `emailUsuario` varchar(255) NOT NULL,
  `loginUsuario` varchar(255) NOT NULL,
  `senhaUsuario` varchar(255) NOT NULL,
  `dataCadastro` timestamp NOT NULL DEFAULT current_timestamp(),
  `telefoneCelular` varchar(45) NOT NULL,
  `ativo` enum('S','N') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `usuario`
--

INSERT INTO `usuario` (`idUsuario`, `nomeUsuario`, `emailUsuario`, `loginUsuario`, `senhaUsuario`, `dataCadastro`, `telefoneCelular`, `ativo`) VALUES
(76, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$lCjzWdbfXc4bw2YjIoWN0OrC.pqweFMqBZuayj3dEw.XtZg.6uBG6', '2025-12-04 13:12:45', '(51)999999999', 'S'),
(77, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$D6ny5Ut/QiLrjuyBeWM8JueY0RGEFTpyWfAmqfl/Ur9TjHnRN13/6', '2025-12-04 13:13:07', '(51)999999999', 'S'),
(78, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$22SQqzplFW30xYdtsk1F9OryhWD3gvdg8hTuouMhyJb4lqCnLf.5K', '2025-12-04 13:14:25', '(51)999999999', 'S'),
(79, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$gYr16fNrtpV7efPD1e0OsOSJDiLZ0RxTqk5jcm8zqk/CFjECy51MG', '2025-12-04 13:15:44', '(51)999999999', 'S'),
(80, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$Tz71Daz9u8uZpZ97gKgUbOdXm1s0PiqpkMmJzQdB1qqoCC2UBYgly', '2025-12-04 13:16:37', '(51)999999999', 'S'),
(81, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$uPfiS59aMJn3Msg4AmsLrO8PYmed1A4iRteAzTMht.6Rr6I/M5EE2', '2025-12-04 13:17:26', '(51)999999999', 'S'),
(82, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$Av6Z330oq8UcHwyChHeQ6ulebr3GPRPyWRLZ1Zk6nJKRqtD3BoH8G', '2025-12-04 13:19:27', '(51)999999999', 'S'),
(83, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$IPh3AEbxD7KsOsQLtohs0OboC4rAgGxur8xobXTgwMpwujFE0BcG.', '2025-12-04 13:21:02', '(51)999999999', 'S'),
(84, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$VxQZfvzYLjn3pDAzsfnykOWOARdA1c3tWQjSDDLf9cFfePac.fY6a', '2025-12-04 13:21:33', '(51)999999999', 'S'),
(85, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$3Di79c4p9IZe3EgjqPNDSeacnYsZW1TXpA7d1JpdVJ1r5fvAmuPcK', '2025-12-04 13:23:07', '(51)999999999', 'S'),
(86, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$6Ktan4avu2gPB2zzMf1O3.Jwuu2gorclBc96FI2etrr7vCQW1u866', '2025-12-04 13:23:43', '(51)999999999', 'S'),
(87, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$3VBoH7KOI9Gzx5h211g8TumiOqL8rYkRtdZKs4/tIYxLQeFatrQKi', '2025-12-04 13:49:38', '(51)999999999', 'S'),
(88, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$/b/X8YFyKf/UByU8LwvsBO.VwD6eIi5frFvNSRBS9bcsF5FmEHslK', '2025-12-04 16:52:04', '(51)999999999', 'S'),
(89, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$BQp3RWZOx5RbJCwDRB3xf.8fvy3kbakl63WLIwtYp6xCHWi.cInYy', '2025-12-04 16:52:32', '(51)999999999', 'S'),
(90, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$UNWMAIDxhv6VQ5zjuChtkeFBsWCPmY8PDsf/SVg4/jJLM9pf/vFam', '2025-12-04 16:53:04', '(51)999999999', 'S'),
(91, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$.D5ryxjAP4KC8K2.u7UXt.yGL.XKI5We0wwu6qwuD99.tFmJBoOtW', '2025-12-04 16:54:17', '(51)999999999', 'S'),
(92, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$YVJrFJQQrGCkDJid5/lB/Oh4CsOVZl06SNpx9wtU9vTM21Jr2NrTe', '2025-12-04 17:00:14', '(51)999999999', 'S'),
(93, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$tClT4ZVEdSDD66L797Z3.eq23SiWl3Vv/uDGSw0HRpLzf1Zmdynde', '2025-12-04 17:01:49', '(51)999999999', 'S'),
(94, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$E84AtSH0q5LFQBNe1TYwt.6r8.SSn6zTSNF5vcSvPF4EFPyMqZZHK', '2025-12-04 17:06:41', '(51)999999999', 'S'),
(95, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$MNHSuHQvMUajGozoZTB9aOUVv0LAlLt0gq7qAjuIyEOxfDiOOTFmW', '2025-12-04 17:08:26', '(51)999999999', 'S'),
(96, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$VSPNU3kwXBCCdxlDrLSAkOnP/ciAp3JAVUuEePFHFp98EzWft8xO.', '2025-12-04 17:09:17', '(51)999999999', 'S'),
(97, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$dCbaG.sXblj1LSxRzN2wo.H16V2FXoqJuaU5F8RF72L5fIgsZHqNW', '2025-12-04 17:12:37', '(51)999999999', 'S'),
(98, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$VkVahOc5uexJqyI5vGCkb.KcrsLUdgS292/HLql4w1HYQeNyaJyQC', '2025-12-04 17:14:23', '(51)999999999', 'S'),
(99, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$rIeeL3RRKEOrRoKIOwJ7xuYRiwxyF9yGLdQHrgG1nFBkGkxtfu11.', '2025-12-04 17:17:27', '(51)999999999', 'S'),
(100, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$/NSTeGrfN6PAwNLY4jgpsON.FHVWLZG4qEJGy/JiukCtu5a3eJ2AK', '2025-12-04 17:18:10', '(51)999999999', 'S'),
(101, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$jGWM7BD23LuilIQhXLG9cOih5JSYZPi4SJhBObCLSbILSCqHqVfNS', '2025-12-04 17:19:17', '(51)999999999', 'S'),
(102, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$64h7YohXXrPuvRGrgLrZuu2oNxXJc/7eLFhMc1igAhtBn3ehqeitW', '2025-12-04 17:20:27', '(51)999999999', 'S'),
(103, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$cMtxsVmMu5gAWWK5cVimFOdjPJz7SjbhtRPJ31MIc95TGdZ7gECTS', '2025-12-04 17:20:59', '(51)999999999', 'S'),
(104, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$1KqwTnWzPB1FczR.m5LRZuYDvEe9QnsP1Vm8togZDnDFA35MuRCsu', '2025-12-04 17:21:40', '(51)999999999', 'S'),
(105, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$21Pjc/xNRY/89ym/SbBbs.yOWVg/gobAZ42MEyMYcHAnroNe1rvym', '2025-12-04 17:22:50', '(51)999999999', 'S'),
(106, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$5IqwJ8wHR5xCo.ZTvst/KOKbTMXRVh6sK/AV/kZcE6U6oqVHjRCxy', '2025-12-04 17:23:39', '(51)999999999', 'S'),
(107, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$O5xc/uNU/uJ0.cQSIgHWWehA7K/quE9M9eTneVB.moNIjLy1xVqiK', '2025-12-04 17:26:20', '(51)999999999', 'S'),
(108, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$1DndeAD4LTPlBR1v2l6.L.onf8PO3S/m9wFxBatuUV2epnkKk0dlG', '2025-12-04 17:26:48', '(51)999999999', 'S'),
(109, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$zXxu8Bk46ibpMCX59APeLOk1vbneDK8b9o2sjZUAOSEII.ByE115W', '2025-12-04 17:27:44', '(51)999999999', 'S'),
(110, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$t7OO5KVp2pfaJwpEsj1iW./GHHPMIeUV248sEozWLCKMAfxTbpI6W', '2025-12-04 17:28:17', '(51)999999999', 'S'),
(111, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$zb0.4IfostDtlGTpqImqSetSbScRcwjNHiu5humuyYKN7iAObjcFW', '2025-12-04 17:39:17', '(51)999999999', 'S'),
(112, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$4PzboKwh8vWkH8l3fY1Lm.gjS.qPoJtGPiY6jOfUtXHYiiGWE4cEi', '2025-12-04 17:54:01', '(51)999999999', 'S'),
(113, 'Claudio Mras', 'mmras6900@gmail.com', 'Claudio', '$2y$10$sGYeARKDm4LP5g7rNlOGkuc/nbRkU.dfkVHDfO7PUsqjxI1KRrVsu', '2025-12-04 17:54:13', '(51)999999999', 'S');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `atendimento`
--
ALTER TABLE `atendimento`
  ADD PRIMARY KEY (`idAtendimento`),
  ADD KEY `idFormaAtendimento` (`idFormaAtendimento`),
  ADD KEY `idPerguntaPublico` (`idPerguntaPublico`),
  ADD KEY `idUsuario` (`idUsuario`);

--
-- Indexes for table `formaatendimento`
--
ALTER TABLE `formaatendimento`
  ADD PRIMARY KEY (`idFormaAtendimento`),
  ADD KEY `idUsuario` (`idUsuario`);

--
-- Indexes for table `perfil`
--
ALTER TABLE `perfil`
  ADD PRIMARY KEY (`idPerfil`),
  ADD KEY `idUsuario` (`idUsuario`);

--
-- Indexes for table `perfilsessao`
--
ALTER TABLE `perfilsessao`
  ADD KEY `idPerfil` (`idPerfil`),
  ADD KEY `idSessao` (`idSessao`);

--
-- Indexes for table `perguntapublico`
--
ALTER TABLE `perguntapublico`
  ADD PRIMARY KEY (`idPerguntaPublico`),
  ADD KEY `idPublico` (`idPublico`),
  ADD KEY `idUsuario` (`idUsuario`);

--
-- Indexes for table `publico`
--
ALTER TABLE `publico`
  ADD PRIMARY KEY (`idPublico`),
  ADD KEY `idUsuario` (`idUsuario`);

--
-- Indexes for table `sessao`
--
ALTER TABLE `sessao`
  ADD PRIMARY KEY (`idSessao`);

--
-- Indexes for table `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`idUsuario`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `atendimento`
--
ALTER TABLE `atendimento`
  MODIFY `idAtendimento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `formaatendimento`
--
ALTER TABLE `formaatendimento`
  MODIFY `idFormaAtendimento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `perfil`
--
ALTER TABLE `perfil`
  MODIFY `idPerfil` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `perguntapublico`
--
ALTER TABLE `perguntapublico`
  MODIFY `idPerguntaPublico` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `publico`
--
ALTER TABLE `publico`
  MODIFY `idPublico` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `sessao`
--
ALTER TABLE `sessao`
  MODIFY `idSessao` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `usuario`
--
ALTER TABLE `usuario`
  MODIFY `idUsuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=114;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `atendimento`
--
ALTER TABLE `atendimento`
  ADD CONSTRAINT `atendimento_ibfk_1` FOREIGN KEY (`idFormaAtendimento`) REFERENCES `formaatendimento` (`idFormaAtendimento`),
  ADD CONSTRAINT `atendimento_ibfk_2` FOREIGN KEY (`idPerguntaPublico`) REFERENCES `perguntapublico` (`idPerguntaPublico`),
  ADD CONSTRAINT `atendimento_ibfk_3` FOREIGN KEY (`idUsuario`) REFERENCES `usuario` (`idUsuario`);

--
-- Constraints for table `formaatendimento`
--
ALTER TABLE `formaatendimento`
  ADD CONSTRAINT `formaatendimento_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuario` (`idUsuario`);

--
-- Constraints for table `perfil`
--
ALTER TABLE `perfil`
  ADD CONSTRAINT `perfil_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuario` (`idUsuario`);

--
-- Constraints for table `perfilsessao`
--
ALTER TABLE `perfilsessao`
  ADD CONSTRAINT `perfilsessao_ibfk_1` FOREIGN KEY (`idPerfil`) REFERENCES `perfil` (`idPerfil`),
  ADD CONSTRAINT `perfilsessao_ibfk_2` FOREIGN KEY (`idSessao`) REFERENCES `sessao` (`idSessao`);

--
-- Constraints for table `perguntapublico`
--
ALTER TABLE `perguntapublico`
  ADD CONSTRAINT `perguntapublico_ibfk_1` FOREIGN KEY (`idPublico`) REFERENCES `publico` (`idPublico`),
  ADD CONSTRAINT `perguntapublico_ibfk_2` FOREIGN KEY (`idUsuario`) REFERENCES `usuario` (`idUsuario`);

--
-- Constraints for table `publico`
--
ALTER TABLE `publico`
  ADD CONSTRAINT `publico_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuario` (`idUsuario`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
