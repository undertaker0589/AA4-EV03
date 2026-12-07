-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 07-12-2026 a las 02:28:12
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
-- Base de datos: `smart_parking`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `parqueo_estado`
--

CREATE TABLE `parqueo_estado` (
  `id` int(11) NOT NULL,
  `puestos_disponibles` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish2_ci;

--
-- Volcado de datos para la tabla `parqueo_estado`
--

INSERT INTO `parqueo_estado` (`id`, `puestos_disponibles`) VALUES
(1, 97);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `registros`
--

CREATE TABLE `registros` (
  `id` int(11) NOT NULL,
  `placa` varchar(200) NOT NULL,
  `hora_ingreso` datetime DEFAULT NULL,
  `hora_salida` datetime DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `horas_cobradas` decimal(6,2) DEFAULT NULL,
  `detalle` varchar(200) DEFAULT NULL,
  `caja` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish2_ci;

--
-- Volcado de datos para la tabla `registros`
--

INSERT INTO `registros` (`id`, `placa`, `hora_ingreso`, `hora_salida`, `precio`, `horas_cobradas`, `detalle`, `caja`) VALUES
(13, 'VNP13C', '2026-03-15 19:11:00', '2026-03-16 19:11:00', 48000.00, 24.00, 'Cobro promediado por 24.0h a $2000/h', 'marlen07'),
(14, 'LQM967', '2026-03-15 19:12:00', '2026-03-16 19:12:00', 48000.00, 24.00, 'Cobro promediado por 24.0h a $2000/h', 'alex123'),
(15, 'KUK619', '2026-03-15 19:18:00', '2026-03-16 19:19:00', 48033.00, 24.02, 'Cobro promediado por 24.02h a $2000/h', 'aleman23'),
(17, 'GHU240', '2026-03-15 20:33:00', '2026-03-16 20:33:00', 48000.00, 24.00, 'Cobro promediado por 24.0h a $2000/h', 'marlen07'),
(27, 'DAF654', '2026-03-24 21:30:00', '2026-03-24 22:24:00', 2000.00, 1.00, 'Cobro mínimo de 1h por $2000', 'marlen07'),
(28, 'VNP13C', '2026-03-24 21:35:00', '2026-03-24 22:33:00', 2000.00, 1.00, 'Cobro mínimo de 1h por $2000', 'marlen07'),
(29, 'ASD123', '2026-02-25 19:44:00', '2026-02-26 19:44:00', 48000.00, 24.00, 'Cobro promediado por 24.0h a $2000/h', 'marlen07'),
(30, 'ERT564', '2026-01-25 19:45:00', '2026-01-26 19:45:00', 48000.00, 24.00, 'Cobro promediado por 24.0h a $2000/h', 'alex123'),
(31, 'MAR123', '2026-03-27 15:53:00', '2026-03-27 19:23:00', 7000.00, 3.50, 'Cobro promediado por 3.5h a $2000/h', 'marlen07'),
(32, 'FRG456', '2026-04-01 16:12:00', '2026-04-02 16:12:00', 48000.00, 24.00, 'Cobro promediado por 24.0h a $2000/h', 'marlen07'),
(33, 'MAE875', '2026-04-01 21:48:00', '2026-04-07 08:10:00', 260733.00, 130.37, 'Cobro promediado por 130.37h a $2000/h', 'marlen07'),
(34, 'VNP13C', '2026-04-02 19:53:00', '2026-04-07 08:13:00', 216667.00, 108.33, 'Cobro promediado por 108.33h a $2000/h', 'marlen07'),
(35, 'TRK346', '2026-04-07 19:01:00', '2026-04-07 21:01:00', 4000.00, 2.00, 'Cobro promediado por 2.0h a $2000/h', 'marlen07'),
(36, 'TYU123', '2026-04-07 19:40:00', '2026-04-07 21:41:00', 4033.00, 2.02, 'Cobro promediado por 2.02h a $2000/h', 'marlen07'),
(37, 'RTY89N', '2026-04-07 19:50:00', '2026-04-06 19:50:00', 0.00, 0.00, 'Horas inválidas', 'marlen07'),
(38, 'lau753', '2026-04-07 19:57:00', '2026-04-07 21:57:00', 4000.00, 2.00, 'Cobro promediado por 2.0h a $2000/h', 'marlen07'),
(39, 'ERO785', '2026-05-08 21:20:00', '2026-05-08 22:53:00', 3100.00, 1.55, 'Cobro promediado por 1.55h a $2000/h', 'marlen07'),
(40, 'LPN456', '2026-06-08 21:21:00', '2026-06-15 09:45:00', 312800.00, 156.40, 'Cobro promediado por 156.4h a $2000/h', 'marlen07'),
(41, 'OLP125', '2026-07-08 21:21:00', '2026-07-10 20:19:00', 93933.00, 46.97, 'Cobro promediado por 46.97h a $2000/h', 'marlen07'),
(42, 'NYU369', '2026-08-08 21:22:00', '2026-08-09 12:32:00', 30333.00, 15.17, 'Cobro promediado por 15.17h a $2000/h', 'marlen07'),
(43, 'PLU785', '2026-09-08 21:22:00', '2026-09-13 17:57:00', 233167.00, 116.58, 'Cobro promediado por 116.58h a $2000/h', 'marlen07'),
(44, 'IYL158', '2026-10-08 21:23:00', NULL, NULL, NULL, NULL, 'marlen07'),
(45, 'VBK756', '2026-11-08 21:24:00', NULL, NULL, NULL, NULL, 'marlen07'),
(46, 'BHT423', '2026-12-08 21:24:00', NULL, NULL, NULL, NULL, 'marlen07'),
(47, 'HWK123', '2026-07-03 19:47:00', '2026-07-03 21:54:00', 4233.00, 2.12, 'Cobro promediado por 2.12h a $2000/h', '123456789');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id_rol` int(11) NOT NULL,
  `descripcion` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish2_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id_rol`, `descripcion`) VALUES
(1, 'administrador'),
(2, 'usuarios');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(200) NOT NULL,
  `apellido` varchar(200) NOT NULL,
  `username` varchar(200) NOT NULL,
  `password` varchar(100) NOT NULL,
  `imagen` varchar(250) NOT NULL,
  `id_rol` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish2_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `apellido`, `username`, `password`, `imagen`, `id_rol`) VALUES
(10, 'Alexander', 'Erazo', 'undertaker', '123', '2026132330_1010073787_3336213.jpg', 1),
(16, 'Marlen', 'Baicue', 'marlen07', '123', '2026150409_6d5e38d19bf4c0c9554b1e6beab75952.jpg', 2),
(23, 'DORIS', 'GONZALEZ', 'sena01', '123', '2026174240_6d5e38d19bf4c0c9554b1e6beab75952.jpg', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `parqueo_estado`
--
ALTER TABLE `parqueo_estado`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `registros`
--
ALTER TABLE `registros`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id_rol`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_rol` (`id_rol`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `parqueo_estado`
--
ALTER TABLE `parqueo_estado`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `registros`
--
ALTER TABLE `registros`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id_rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
