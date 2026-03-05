-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 05-03-2026 a las 23:13:24
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `sistema_academico`
--

DELIMITER $$
--
-- Procedimientos
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_curso` (IN `p_operacion` VARCHAR(10), IN `p_id_curso` INT, IN `p_nombre` VARCHAR(100), IN `p_creditos` INT)   BEGIN

-- LISTAR CURSOS
IF p_operacion = 'LISTAR' THEN
    SELECT * FROM curso;
END IF;

-- BUSCAR CURSO POR ID
IF p_operacion = 'SELECT' THEN
    SELECT *
    FROM curso
    WHERE id_curso = p_id_curso;
END IF;

END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_escuela` (IN `p_operacion` VARCHAR(10), IN `p_id_escuela` INT, IN `p_nombre` VARCHAR(100))   BEGIN

-- LISTAR ESCUELAS
IF p_operacion = 'LISTAR' THEN
    SELECT * FROM escuela;
END IF;

-- BUSCAR ESCUELA POR ID
IF p_operacion = 'SELECT' THEN
    SELECT *
    FROM escuela
    WHERE id_escuela = p_id_escuela;
END IF;

END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_estudiante` (IN `p_operacion` VARCHAR(10), IN `p_id_estudiante` INT, IN `p_nombres` VARCHAR(100), IN `p_apellidos` VARCHAR(100), IN `p_correo` VARCHAR(100), IN `p_id_escuela` INT)   BEGIN

-- LISTAR TODOS LOS ESTUDIANTES
IF p_operacion = 'LISTAR' THEN
    SELECT * FROM estudiante;
END IF;

-- BUSCAR POR ID
IF p_operacion = 'SELECT' THEN
    SELECT *
    FROM estudiante
    WHERE id_estudiante = p_id_estudiante;
END IF;

-- BUSCAR POR NOMBRE
IF p_operacion = 'BUSCAR' THEN
    SELECT *
    FROM estudiante
    WHERE nombres LIKE CONCAT('%',p_nombres,'%');
END IF;

-- INSERTAR ESTUDIANTE
IF p_operacion = 'INSERT' THEN
    INSERT INTO estudiante(nombres, apellidos, correo, id_escuela)
    VALUES(p_nombres,p_apellidos,p_correo,p_id_escuela);
END IF;

END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_matricula` (IN `p_operacion` VARCHAR(10), IN `p_id_matricula` INT, IN `p_id_estudiante` INT, IN `p_id_curso` INT)   BEGIN

-- LISTAR MATRÍCULAS
IF p_operacion = 'LISTAR' THEN
    SELECT * FROM matricula;
END IF;

-- BUSCAR MATRÍCULA POR ID
IF p_operacion = 'SELECT' THEN
    SELECT *
    FROM matricula
    WHERE id_matricula = p_id_matricula;
END IF;

END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `curso`
--

CREATE TABLE `curso` (
  `id_curso` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `creditos` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `curso`
--

INSERT INTO `curso` (`id_curso`, `nombre`, `creditos`) VALUES
(1, 'Programación I', 4),
(2, 'Base de Datos', 4),
(3, 'Algoritmos', 3),
(4, 'Estructuras de Datos', 4),
(5, 'Matemática Discreta', 3),
(6, 'Ingeniería de Software', 4),
(7, 'Redes de Computadoras', 3),
(8, 'Inteligencia Artificial', 4),
(9, 'Estadística', 3),
(10, 'Seguridad Informática', 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `escuela`
--

CREATE TABLE `escuela` (
  `id_escuela` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `escuela`
--

INSERT INTO `escuela` (`id_escuela`, `nombre`) VALUES
(1, 'Ingeniería de Sistemas'),
(2, 'Ingeniería Civil'),
(3, 'Ingeniería Industrial'),
(4, 'Administración de Empresas'),
(5, 'Contabilidad');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estudiante`
--

CREATE TABLE `estudiante` (
  `id_estudiante` int(11) NOT NULL,
  `nombres` varchar(100) DEFAULT NULL,
  `apellidos` varchar(100) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `id_escuela` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `estudiante`
--

INSERT INTO `estudiante` (`id_estudiante`, `nombres`, `apellidos`, `correo`, `id_escuela`) VALUES
(1, 'Juan', 'Perez', 'juan.perez@gmail.com', 1),
(2, 'Maria', 'Gomez', 'maria.gomez@gmail.com', 1),
(3, 'Carlos', 'Lopez', 'carlos.lopez@gmail.com', 2),
(4, 'Ana', 'Torres', 'ana.torres@gmail.com', 2),
(5, 'Luis', 'Ramirez', 'luis.ramirez@gmail.com', 3),
(6, 'Sofia', 'Castro', 'sofia.castro@gmail.com', 3),
(7, 'Pedro', 'Rojas', 'pedro.rojas@gmail.com', 4),
(8, 'Lucia', 'Diaz', 'lucia.diaz@gmail.com', 4),
(9, 'Diego', 'Vargas', 'diego.vargas@gmail.com', 5),
(10, 'Elena', 'Mendoza', 'elena.mendoza@gmail.com', 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `matricula`
--

CREATE TABLE `matricula` (
  `id_matricula` int(11) NOT NULL,
  `id_estudiante` int(11) DEFAULT NULL,
  `id_curso` int(11) DEFAULT NULL,
  `ciclo` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `matricula`
--

INSERT INTO `matricula` (`id_matricula`, `id_estudiante`, `id_curso`, `ciclo`) VALUES
(1, 1, 1, '2025-I'),
(2, 2, 2, '2025-I'),
(3, 3, 3, '2025-I'),
(4, 4, 4, '2025-I'),
(5, 5, 5, '2025-I'),
(6, 6, 6, '2025-II'),
(7, 7, 7, '2025-II'),
(8, 8, 8, '2025-II'),
(9, 9, 9, '2025-II'),
(10, 10, 10, '2025-II');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `curso`
--
ALTER TABLE `curso`
  ADD PRIMARY KEY (`id_curso`);

--
-- Indices de la tabla `escuela`
--
ALTER TABLE `escuela`
  ADD PRIMARY KEY (`id_escuela`);

--
-- Indices de la tabla `estudiante`
--
ALTER TABLE `estudiante`
  ADD PRIMARY KEY (`id_estudiante`),
  ADD KEY `id_escuela` (`id_escuela`);

--
-- Indices de la tabla `matricula`
--
ALTER TABLE `matricula`
  ADD PRIMARY KEY (`id_matricula`),
  ADD KEY `id_estudiante` (`id_estudiante`),
  ADD KEY `id_curso` (`id_curso`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `curso`
--
ALTER TABLE `curso`
  MODIFY `id_curso` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `escuela`
--
ALTER TABLE `escuela`
  MODIFY `id_escuela` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `estudiante`
--
ALTER TABLE `estudiante`
  MODIFY `id_estudiante` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `matricula`
--
ALTER TABLE `matricula`
  MODIFY `id_matricula` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `estudiante`
--
ALTER TABLE `estudiante`
  ADD CONSTRAINT `estudiante_ibfk_1` FOREIGN KEY (`id_escuela`) REFERENCES `escuela` (`id_escuela`);

--
-- Filtros para la tabla `matricula`
--
ALTER TABLE `matricula`
  ADD CONSTRAINT `matricula_ibfk_1` FOREIGN KEY (`id_estudiante`) REFERENCES `estudiante` (`id_estudiante`),
  ADD CONSTRAINT `matricula_ibfk_2` FOREIGN KEY (`id_curso`) REFERENCES `curso` (`id_curso`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
