-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 10-09-2025 a las 18:39:29
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `upperdb`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `centros_costo`
--

CREATE TABLE `centros_costo` (
  `id_centrocosto` int(11) NOT NULL,
  `nombre_centrocosto` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `centros_trabajo`
--

CREATE TABLE `centros_trabajo` (
  `id_centrotrabajo` int(11) NOT NULL,
  `id_empresa` int(11) DEFAULT NULL,
  `estado_ubicacion` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `centros_trabajo`
--

INSERT INTO `centros_trabajo` (`id_centrotrabajo`, `id_empresa`, `estado_ubicacion`) VALUES
(1, 1, 'Estado de México - CEDIC'),
(2, 1, 'Ciudad de México - CEDIM'),
(3, 2, 'Ciudad de México - CDMX'),
(4, 2, 'Monterrey - MTY'),
(5, 3, 'Ciudad de México - CDMX'),
(6, 3, 'Guadalajara - GDL'),
(7, 4, 'Global');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresas`
--

CREATE TABLE `empresas` (
  `id_empresa` int(11) NOT NULL,
  `nombre_empresa` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empresas`
--

INSERT INTO `empresas` (`id_empresa`, `nombre_empresa`) VALUES
(1, 'INGRAM'),
(2, 'CVA'),
(3, 'CEVA Logistics'),
(4, 'Upper Logistics');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estatus_calidad`
--

CREATE TABLE `estatus_calidad` (
  `id_estatus_calidad` int(11) NOT NULL,
  `estatus_calidad` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `estatus_calidad`
--

INSERT INTO `estatus_calidad` (`id_estatus_calidad`, `estatus_calidad`) VALUES
(1, 'Autorizado'),
(2, 'Rechazado'),
(3, 'En revisión');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estatus_factura`
--

CREATE TABLE `estatus_factura` (
  `id_estatus_factura` int(11) NOT NULL,
  `estatus_factura` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `estatus_factura`
--

INSERT INTO `estatus_factura` (`id_estatus_factura`, `estatus_factura`) VALUES
(1, 'Facturado'),
(2, 'No facturado'),
(3, 'En revisión');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estatus_proceso`
--

CREATE TABLE `estatus_proceso` (
  `id_estatus_proceso` int(11) NOT NULL,
  `estatus_proceso` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `estatus_proceso`
--

INSERT INTO `estatus_proceso` (`id_estatus_proceso`, `estatus_proceso`) VALUES
(1, 'Pendiente'),
(2, 'En proceso'),
(3, 'Completado');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `facturas`
--

CREATE TABLE `facturas` (
  `id_factura` int(11) NOT NULL,
  `id_orden` int(11) DEFAULT NULL,
  `id_estatus_factura` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `marcas`
--

CREATE TABLE `marcas` (
  `id_marca` int(11) NOT NULL,
  `nombre_marca` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ordenes_trabajo`
--

CREATE TABLE `ordenes_trabajo` (
  `id_orden` int(11) NOT NULL,
  `id_solicitud` int(11) DEFAULT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `id_estatus_proceso` int(11) DEFAULT NULL,
  `id_estatus_calidad` int(11) DEFAULT NULL,
  `id_marca` int(11) DEFAULT NULL,
  `subtotal_precio` decimal(8,2) DEFAULT NULL,
  `total_precio` decimal(8,2) DEFAULT NULL,
  `hora_inicio` date DEFAULT NULL,
  `hora_final` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL,
  `id_centrotrabajo` int(11) NOT NULL,
  `nombre_producto` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id_rol` int(11) NOT NULL,
  `nombre_rol` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id_rol`, `nombre_rol`) VALUES
(1, 'Administrador'),
(2, 'Gerente'),
(3, 'Coordinador'),
(4, 'Team Leader'),
(5, 'Calidad'),
(6, 'Facturación'),
(7, 'Cliente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicios_empresa`
--

CREATE TABLE `servicios_empresa` (
  `id_servicio` int(11) NOT NULL,
  `nombre_servicio` varchar(250) DEFAULT NULL,
  `precio` decimal(8,2) DEFAULT NULL,
  `id_centrotrabajo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `solicitudes`
--

CREATE TABLE `solicitudes` (
  `id_solicitud` int(11) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `id_servicio` int(11) DEFAULT NULL,
  `id_centrotrabajo` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `id_centrocosto` int(11) DEFAULT NULL,
  `cantidad_servicio` int(11) DEFAULT NULL,
  `area_trabajo` varchar(250) DEFAULT NULL,
  `fecha_alta` date DEFAULT NULL,
  `periodo_semana` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nombre_usuario` varchar(100) DEFAULT NULL,
  `contraseña_usuario` varchar(255) DEFAULT NULL,
  `id_rol` int(11) DEFAULT NULL,
  `id_centrotrabajo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre_usuario`, `contraseña_usuario`, `id_rol`, `id_centrotrabajo`) VALUES
(1, 'admin', '$2y$10$yvsJ5XE0PCDJhw/M3g9C9eWntONpKqiAhvufaBI2A8LGA8czcaGBK', 1, 7);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `centros_costo`
--
ALTER TABLE `centros_costo`
  ADD PRIMARY KEY (`id_centrocosto`);

--
-- Indices de la tabla `centros_trabajo`
--
ALTER TABLE `centros_trabajo`
  ADD PRIMARY KEY (`id_centrotrabajo`),
  ADD KEY `id_empresa` (`id_empresa`);

--
-- Indices de la tabla `empresas`
--
ALTER TABLE `empresas`
  ADD PRIMARY KEY (`id_empresa`);

--
-- Indices de la tabla `estatus_calidad`
--
ALTER TABLE `estatus_calidad`
  ADD PRIMARY KEY (`id_estatus_calidad`);

--
-- Indices de la tabla `estatus_factura`
--
ALTER TABLE `estatus_factura`
  ADD PRIMARY KEY (`id_estatus_factura`);

--
-- Indices de la tabla `estatus_proceso`
--
ALTER TABLE `estatus_proceso`
  ADD PRIMARY KEY (`id_estatus_proceso`);

--
-- Indices de la tabla `facturas`
--
ALTER TABLE `facturas`
  ADD PRIMARY KEY (`id_factura`),
  ADD KEY `id_estatus_factura` (`id_estatus_factura`);

--
-- Indices de la tabla `marcas`
--
ALTER TABLE `marcas`
  ADD PRIMARY KEY (`id_marca`);

--
-- Indices de la tabla `ordenes_trabajo`
--
ALTER TABLE `ordenes_trabajo`
  ADD PRIMARY KEY (`id_orden`),
  ADD KEY `id_solicitud` (`id_solicitud`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_estatus_proceso` (`id_estatus_proceso`),
  ADD KEY `id_estatus_calidad` (`id_estatus_calidad`),
  ADD KEY `id_marca` (`id_marca`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`),
  ADD KEY `fk_producto_centrotrabajo` (`id_centrotrabajo`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id_rol`);

--
-- Indices de la tabla `servicios_empresa`
--
ALTER TABLE `servicios_empresa`
  ADD PRIMARY KEY (`id_servicio`),
  ADD KEY `id_centrotrabajo` (`id_centrotrabajo`);

--
-- Indices de la tabla `solicitudes`
--
ALTER TABLE `solicitudes`
  ADD PRIMARY KEY (`id_solicitud`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_servicio` (`id_servicio`),
  ADD KEY `id_centrotrabajo` (`id_centrotrabajo`),
  ADD KEY `id_producto` (`id_producto`),
  ADD KEY `id_centrocosto` (`id_centrocosto`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD KEY `id_rol` (`id_rol`),
  ADD KEY `id_centrotrabajo` (`id_centrotrabajo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `centros_costo`
--
ALTER TABLE `centros_costo`
  MODIFY `id_centrocosto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `centros_trabajo`
--
ALTER TABLE `centros_trabajo`
  MODIFY `id_centrotrabajo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `empresas`
--
ALTER TABLE `empresas`
  MODIFY `id_empresa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `estatus_calidad`
--
ALTER TABLE `estatus_calidad`
  MODIFY `id_estatus_calidad` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `estatus_factura`
--
ALTER TABLE `estatus_factura`
  MODIFY `id_estatus_factura` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `estatus_proceso`
--
ALTER TABLE `estatus_proceso`
  MODIFY `id_estatus_proceso` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `facturas`
--
ALTER TABLE `facturas`
  MODIFY `id_factura` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `marcas`
--
ALTER TABLE `marcas`
  MODIFY `id_marca` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `ordenes_trabajo`
--
ALTER TABLE `ordenes_trabajo`
  MODIFY `id_orden` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id_rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `servicios_empresa`
--
ALTER TABLE `servicios_empresa`
  MODIFY `id_servicio` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `solicitudes`
--
ALTER TABLE `solicitudes`
  MODIFY `id_solicitud` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `centros_trabajo`
--
ALTER TABLE `centros_trabajo`
  ADD CONSTRAINT `centros_trabajo_ibfk_1` FOREIGN KEY (`id_empresa`) REFERENCES `empresas` (`id_empresa`);

--
-- Filtros para la tabla `facturas`
--
ALTER TABLE `facturas`
  ADD CONSTRAINT `facturas_ibfk_1` FOREIGN KEY (`id_estatus_factura`) REFERENCES `estatus_factura` (`id_estatus_factura`);

--
-- Filtros para la tabla `ordenes_trabajo`
--
ALTER TABLE `ordenes_trabajo`
  ADD CONSTRAINT `ordenes_trabajo_ibfk_1` FOREIGN KEY (`id_solicitud`) REFERENCES `solicitudes` (`id_solicitud`),
  ADD CONSTRAINT `ordenes_trabajo_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `ordenes_trabajo_ibfk_3` FOREIGN KEY (`id_estatus_proceso`) REFERENCES `estatus_proceso` (`id_estatus_proceso`),
  ADD CONSTRAINT `ordenes_trabajo_ibfk_4` FOREIGN KEY (`id_estatus_calidad`) REFERENCES `estatus_calidad` (`id_estatus_calidad`),
  ADD CONSTRAINT `ordenes_trabajo_ibfk_5` FOREIGN KEY (`id_marca`) REFERENCES `marcas` (`id_marca`);

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `fk_producto_centrotrabajo` FOREIGN KEY (`id_centrotrabajo`) REFERENCES `centros_trabajo` (`id_centrotrabajo`);

--
-- Filtros para la tabla `servicios_empresa`
--
ALTER TABLE `servicios_empresa`
  ADD CONSTRAINT `servicios_empresa_ibfk_1` FOREIGN KEY (`id_centrotrabajo`) REFERENCES `centros_trabajo` (`id_centrotrabajo`);

--
-- Filtros para la tabla `solicitudes`
--
ALTER TABLE `solicitudes`
  ADD CONSTRAINT `solicitudes_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `solicitudes_ibfk_2` FOREIGN KEY (`id_servicio`) REFERENCES `servicios_empresa` (`id_servicio`),
  ADD CONSTRAINT `solicitudes_ibfk_3` FOREIGN KEY (`id_centrotrabajo`) REFERENCES `centros_trabajo` (`id_centrotrabajo`),
  ADD CONSTRAINT `solicitudes_ibfk_4` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`),
  ADD CONSTRAINT `solicitudes_ibfk_5` FOREIGN KEY (`id_centrocosto`) REFERENCES `centros_costo` (`id_centrocosto`);

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`),
  ADD CONSTRAINT `usuarios_ibfk_2` FOREIGN KEY (`id_centrotrabajo`) REFERENCES `centros_trabajo` (`id_centrotrabajo`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
