-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 16-07-2024 a las 04:37:39
-- Versión del servidor: 10.4.28-MariaDB
-- Versión de PHP: 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `restaurante`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `config`
--

CREATE TABLE `config` (
  `id` int(11) NOT NULL,
  `ruc` varchar(15) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `telefono` varchar(11) NOT NULL,
  `direccion` text NOT NULL,
  `mensaje` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Volcado de datos para la tabla `config`
--

INSERT INTO `config` (`id`, `ruc`, `nombre`, `telefono`, `direccion`, `mensaje`) VALUES
(1, '2010154085', 'Restaurante KingFood', '980775060', 'Lima - Perú', 'Gracias por su preferencia');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_pedidos`
--

CREATE TABLE `detalle_pedidos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(200) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `comentario` text DEFAULT NULL,
  `id_pedido` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Volcado de datos para la tabla `detalle_pedidos`
--

INSERT INTO `detalle_pedidos` (`id`, `nombre`, `precio`, `cantidad`, `comentario`, `id_pedido`) VALUES
(9, 'Chaufa', 15.00, 1, 'sdasd', 5),
(10, 'Chaufa', 15.00, 1, '', 6),
(11, 'Arroz con Pollo', 21.00, 2, '', 6),
(12, 'Arroz con Pollo', 21.00, 1, '', 7),
(13, 'Pisco Sour', 18.00, 2, '', 8),
(14, 'Rocoto Relleno', 17.00, 1, '', 8),
(15, 'Pollo a la Brasa', 22.00, 1, '', 8),
(16, 'Arroz con pollo', 12.00, 1, '', 9);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `id` int(11) NOT NULL,
  `id_sala` int(11) NOT NULL,
  `num_mesa` int(11) NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `total` decimal(10,2) NOT NULL,
  `estado` enum('PENDIENTE','FINALIZADO') NOT NULL DEFAULT 'PENDIENTE',
  `usuario` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Volcado de datos para la tabla `pedidos`
--

INSERT INTO `pedidos` (`id`, `id_sala`, `num_mesa`, `fecha`, `total`, `estado`, `usuario`) VALUES
(5, 10, 1, '2024-07-15 21:11:27', 15.00, 'FINALIZADO', 'Steven Lara'),
(6, 10, 1, '2024-07-16 00:51:46', 57.00, 'FINALIZADO', 'Andre Sajami'),
(7, 10, 1, '2024-07-16 02:02:21', 21.00, 'PENDIENTE', 'Steven Lara'),
(8, 10, 2, '2024-07-16 02:35:12', 75.00, 'PENDIENTE', 'Steven Lara'),
(9, 10, 3, '2026-08-19 22:35:15', 12.00, 'FINALIZADO', 'Jersson');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `platos`
--

CREATE TABLE `platos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(200) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `fecha` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Volcado de datos para la tabla `platos`
--

INSERT INTO `platos` (`id`, `nombre`, `precio`, `fecha`) VALUES
(4, 'TACU TACU', 25.00, '2024-07-01'),
(5, 'ARROZ CON POLLO', 22.00, '2024-07-01'),
(6, 'Chaufa', 15.00, '2024-07-15'),
(7, 'Arroz con Pollo', 21.00, '2024-07-15'),
(8, 'Rocoto Relleno', 17.00, '2024-07-15'),
(9, 'Arroz con Pato', 28.00, '2024-07-15'),
(10, 'Chaufa de Pollo', 16.00, '2024-07-15'),
(11, 'Chicharrón de Pescado', 14.00, '2024-07-15'),
(12, 'Sopa Criolla', 13.00, '2024-07-15'),
(13, 'Pisco Sour', 18.00, '2024-07-15'),
(14, 'Inca Kola', 5.00, '2024-07-15'),
(15, 'Chicha Morada', 8.00, '2024-07-15'),
(16, 'Cremolada de Frutas', 10.00, '2024-07-15'),
(17, 'Mazamorra Morada', 7.00, '2024-07-15'),
(18, 'Suspiro a la Limeña', 12.00, '2024-07-15'),
(19, 'Alfajor', 3.00, '2024-07-15'),
(20, 'Picarones', 9.00, '2024-07-15'),
(21, 'Tamal Criollo', 6.00, '2024-07-15'),
(22, 'Pollo a la Brasa', 22.00, '2024-07-15'),
(23, 'Butifarra', 11.00, '2024-07-15'),
(24, 'Tallarín Saltado', 21.00, '2024-07-15'),
(25, 'Ceviche de Pescado', 28.00, '2024-07-15'),
(26, 'Parihuela', 26.00, '2024-07-15'),
(27, 'Papa Rellena', 16.00, '2024-07-15'),
(28, 'Sudado de Pescado', 24.00, '2024-07-15'),
(29, 'Leche de Tigre', 15.00, '2024-07-15'),
(30, 'Chupe de Camarones', 30.00, '2024-07-15'),
(32, 'Arroz con pollo', 12.00, '2026-08-19'),
(33, 'Bistec a lo pobre', 15.00, '2026-08-19'),
(34, 'Tallarines rojos', 13.00, '2026-08-19');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `salas`
--

CREATE TABLE `salas` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `mesas` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Volcado de datos para la tabla `salas`
--

INSERT INTO `salas` (`id`, `nombre`, `mesas`) VALUES
(10, 'Principal', 10),
(11, 'Terraza', 4),
(12, 'Piso 2', 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(200) NOT NULL,
  `correo` varchar(200) NOT NULL,
  `pass` varchar(50) NOT NULL,
  `rol` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `correo`, `pass`, `rol`) VALUES
(4, 'Steven Lara', 'u21229466@utp.edu.pe', '123456', 'Administrador'),
(5, 'Andre Sajami', 'u123456@utp.edu.pe', '123456', 'Asistente'),
(6, 'Jose', '1523493@utp.edu.pe', '123456', 'Administrador'),
(9, 'Jersson', 'u21211601@utp.edu.pe', '123456', 'Administrador');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `config`
--
ALTER TABLE `config`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `detalle_pedidos`
--
ALTER TABLE `detalle_pedidos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_pedido` (`id_pedido`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_sala` (`id_sala`);

--
-- Indices de la tabla `platos`
--
ALTER TABLE `platos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `salas`
--
ALTER TABLE `salas`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `config`
--
ALTER TABLE `config`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `detalle_pedidos`
--
ALTER TABLE `detalle_pedidos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `platos`
--
ALTER TABLE `platos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT de la tabla `salas`
--
ALTER TABLE `salas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalle_pedidos`
--
ALTER TABLE `detalle_pedidos`
  ADD CONSTRAINT `detalle_pedidos_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id`);

--
-- Filtros para la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`id_sala`) REFERENCES `salas` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
