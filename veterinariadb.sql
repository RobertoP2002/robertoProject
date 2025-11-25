-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 16-11-2025 a las 21:26:04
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
-- Base de datos: `veterinariadb`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auth_group`
--

INSERT INTO `auth_group` (`id`, `name`) VALUES
(1, 'Administrador'),
(3, 'Recepcionista'),
(2, 'Veterinarios');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auth_group_permissions`
--

INSERT INTO `auth_group_permissions` (`id`, `group_id`, `permission_id`) VALUES
(1, 1, 1),
(2, 1, 2),
(3, 1, 3),
(4, 1, 4),
(5, 1, 5),
(6, 1, 6),
(7, 1, 7),
(8, 1, 8),
(9, 1, 9),
(10, 1, 10),
(11, 1, 11),
(12, 1, 12),
(13, 1, 13),
(14, 1, 14),
(15, 1, 15),
(16, 1, 16),
(17, 1, 17),
(18, 1, 18),
(19, 1, 19),
(20, 1, 20),
(21, 1, 21),
(22, 1, 22),
(23, 1, 23),
(24, 1, 24),
(25, 1, 25),
(26, 1, 26),
(27, 1, 27),
(28, 1, 28),
(29, 1, 29),
(30, 1, 30),
(31, 1, 31),
(32, 1, 32),
(33, 1, 33),
(34, 1, 34),
(35, 1, 35),
(36, 1, 36),
(37, 1, 37),
(38, 1, 38),
(39, 1, 39),
(40, 1, 40),
(48, 2, 25),
(49, 2, 26),
(50, 2, 28),
(51, 2, 29),
(52, 2, 30),
(41, 2, 32),
(42, 2, 33),
(43, 2, 34),
(44, 2, 36),
(45, 2, 37),
(46, 2, 38),
(47, 2, 40),
(58, 3, 25),
(59, 3, 26),
(60, 3, 28),
(53, 3, 32),
(54, 3, 33),
(55, 3, 34),
(56, 3, 36),
(57, 3, 40);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add cliente', 7, 'add_cliente'),
(26, 'Can change cliente', 7, 'change_cliente'),
(27, 'Can delete cliente', 7, 'delete_cliente'),
(28, 'Can view cliente', 7, 'view_cliente'),
(29, 'Can add especie', 8, 'add_especie'),
(30, 'Can change especie', 8, 'change_especie'),
(31, 'Can delete especie', 8, 'delete_especie'),
(32, 'Can view especie', 8, 'view_especie'),
(33, 'Can add mascota', 9, 'add_mascota'),
(34, 'Can change mascota', 9, 'change_mascota'),
(35, 'Can delete mascota', 9, 'delete_mascota'),
(36, 'Can view mascota', 9, 'view_mascota'),
(37, 'Can add medicamento', 10, 'add_medicamento'),
(38, 'Can change medicamento', 10, 'change_medicamento'),
(39, 'Can delete medicamento', 10, 'delete_medicamento'),
(40, 'Can view medicamento', 10, 'view_medicamento');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(2, 'pbkdf2_sha256$1000000$LVucqvpZ0NacBU6igGTYPS$rScVzg7FOUEJtzZAfb/RfrTip2bDvKsoxDeTznIfv/M=', '2025-11-16 20:25:14.000000', 1, 'admin', '', '', 'admin@admin.cl', 1, 1, '2025-11-05 14:19:48.000000'),
(7, 'pbkdf2_sha256$1000000$tDiJyacIr3TZcdLrVUlgDJ$Q43eWWLPJF8SYAghVtL/ygCc9DnYgSi5QEofxZ3V2QY=', '2025-11-12 14:02:29.000000', 0, 'Veterinario', '', '', 'Veterinario@ejemplo.cl', 0, 1, '2025-11-11 21:36:43.000000'),
(8, 'pbkdf2_sha256$1000000$woAZ46LvCPg2inLYZP5Cwg$Kp8fKtSlHNyKUUKb2lOP4E4QOo5Tsr359KfJifUkULc=', '2025-11-16 20:21:26.000000', 0, 'Recepcionista', '', '', 'recepcionista@ejemplo.cl', 0, 1, '2025-11-11 21:40:40.000000');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auth_user_groups`
--

INSERT INTO `auth_user_groups` (`id`, `user_id`, `group_id`) VALUES
(1, 2, 1),
(4, 7, 2),
(5, 8, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `rut` varchar(12) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `email` varchar(254) NOT NULL,
  `telefono` varchar(15) NOT NULL,
  `direccion` varchar(100) DEFAULT NULL,
  `edad` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`rut`, `nombre`, `apellido`, `email`, `telefono`, `direccion`, `edad`) VALUES
('11.222.333-4', 'Roberto', 'Poblete', 'correoej@gmail.com', '+56911223344', 'Inacap, Los angeless', 23),
('12.098.567-4', 'maximiliano', 'poblete', 'ejemplocorreo@ejemplo.cl', '+56911223344', 'Inacap, Los angeless', 23),
('35.765.297-3', 'Pedro', 'picapiedras', 'pedro@gmail.cl', '56987395731', 'los angeles, av colon', 45),
('45.123.765-8', 'Alfonso', 'medina', 'alfonso@gmail.com', '+56975289654', 'Los angeles. av ohiggins', 32),
('45.983.629-4', 'Juan', 'Andres', 'juanandres@gmail.cl', '+56912347839', 'Los angeles. av arturo pratt', 24),
('76.984.831-9', 'jose', 'reyes', 'jose@gmail.cl', '5698739577', 'los angeles, calle los lagos', 32),
('82.123.648-k', 'jose', 'carrera', 'josecarrera@gmail.cl', '+56912347789', 'Los angeles. av alan turing', 42);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2025-11-10 18:44:33.000000', '1', 'Administrador', 1, '[{\"added\": {}}]', 3, 2),
(2, '2025-11-10 18:44:38.000000', '1', 'Administrador', 2, '[]', 3, 2),
(3, '2025-11-10 18:48:15.000000', '2', 'Veterinarios', 1, '[{\"added\": {}}]', 3, 2),
(4, '2025-11-10 18:49:56.000000', '3', 'Recepcionista', 1, '[{\"added\": {}}]', 3, 2),
(5, '2025-11-10 18:49:57.000000', '3', 'Recepcionista', 2, '[]', 3, 2),
(6, '2025-11-10 18:52:12.000000', '2', 'admin', 2, '[{\"changed\": {\"fields\": [\"Groups\"]}}]', 4, 2),
(7, '2025-11-10 18:52:29.000000', '1', 'Administrador', 2, '[]', 3, 2),
(8, '2025-11-10 18:54:26.000000', '3', 'Recepcionista', 1, '[{\"added\": {}}]', 4, 2),
(9, '2025-11-10 18:54:43.000000', '3', 'Recepcionista', 2, '[{\"changed\": {\"fields\": [\"Groups\"]}}]', 4, 2),
(10, '2025-11-10 18:56:13.000000', '4', 'Veterinario1', 1, '[{\"added\": {}}]', 4, 2),
(11, '2025-11-10 18:56:24.000000', '4', 'Veterinario1', 2, '[{\"changed\": {\"fields\": [\"Groups\"]}}]', 4, 2),
(12, '2025-11-11 21:33:21.000000', '5', 'robertovet1', 3, '', 4, 2),
(13, '2025-11-11 21:33:27.000000', '4', 'Veterinario1', 3, '', 4, 2),
(14, '2025-11-11 21:36:00.000000', '6', 'Veterinario', 3, '', 4, 2),
(15, '2025-11-11 21:37:26.000000', '7', 'Veterinario', 2, '[{\"changed\": {\"fields\": [\"Groups\"]}}]', 4, 2),
(16, '2025-11-11 21:40:02.000000', '3', 'Recepcionista', 3, '', 4, 2),
(17, '2025-11-11 21:41:14.000000', '8', 'Recepcionista', 2, '[{\"changed\": {\"fields\": [\"Groups\"]}}]', 4, 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(7, 'pobleteApp', 'cliente'),
(8, 'pobleteApp', 'especie'),
(9, 'pobleteApp', 'mascota'),
(10, 'pobleteApp', 'medicamento'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-11-03 20:45:47.000000'),
(2, 'auth', '0001_initial', '2025-11-03 20:45:47.000000'),
(3, 'admin', '0001_initial', '2025-11-03 20:45:47.000000'),
(4, 'admin', '0002_logentry_remove_auto_add', '2025-11-03 20:45:47.000000'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-11-03 20:45:47.000000'),
(6, 'contenttypes', '0002_remove_content_type_name', '2025-11-03 20:45:47.000000'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-11-03 20:45:47.000000'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-11-03 20:45:47.000000'),
(9, 'auth', '0004_alter_user_username_opts', '2025-11-03 20:45:47.000000'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-11-03 20:45:47.000000'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-11-03 20:45:47.000000'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-11-03 20:45:47.000000'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-11-03 20:45:47.000000'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-11-03 20:45:47.000000'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-11-03 20:45:47.000000'),
(16, 'auth', '0011_update_proxy_permissions', '2025-11-03 20:45:47.000000'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-11-03 20:45:47.000000'),
(18, 'pobleteApp', '0001_initial', '2025-11-03 20:45:48.000000'),
(19, 'pobleteApp', '0002_especie_remove_producto_categoria_and_more', '2025-11-03 20:45:48.000000'),
(20, 'sessions', '0001_initial', '2025-11-03 20:45:48.000000');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('9xj2i1hmo83z4a7nka6ejnvnvivfmff5', '.eJxVjDsOwjAQBe_iGlles_5R0ucMlj9rHEC2FCcV4u4QKQW0b2bei_mwrdVvgxY_Z3Zhkp1-txjSg9oO8j20W-ept3WZI98VftDBp57peT3cv4MaRv3WCbWwOhRwKZ6FdCAAjNNYUEldEkYoigCUFoasBB2dzLagJMg2Exr2_gC3Kjbm:1vKjJC:1fRMh8L0UUgJ8QljYClbyx7RqFIshWKP8C3Yj2KA_Ck', '2025-11-30 20:25:14.000000'),
('oepu2zwljy0ej8nx8zcp58ptk5adrqqa', '.eJxVjEEOgjAQRe_StWlamMLUpXvP0Ew7M4IaSCisjHdXEha6_e-9_zKJtnVIW5UljWzOBs3pd8tUHjLtgO803WZb5mldxmx3xR602uvM8rwc7t_BQHX41qDIzneQtSfMoCE60I4UpFdqiZqmaMdBYkTgHJFLaCWooO89BKfm_QEBnziE:1vJM6t:bdzGlMgZ800z5_6au4CNUgEj9yQR78GNhC0PUaY63Dk', '2025-11-27 01:26:51.000000');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `especie`
--

CREATE TABLE `especie` (
  `id` bigint(20) NOT NULL,
  `nombre` varchar(30) NOT NULL,
  `foto` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `especie`
--

INSERT INTO `especie` (`id`, `nombre`, `foto`) VALUES
(2, 'CABALLO', 'especies/caballos_JhXrGhA.jpg'),
(3, 'GATO', 'especies/gatos_hJLHwKp.jpg'),
(4, 'PERRO', 'especies/perros_ax9Xc6L.jpg'),
(5, 'HURON', 'especies/huron_Qo7elYX.jpg'),
(6, 'TORTUGA', 'especies/tortuga_RMeVIVj.jpg'),
(8, 'hamster', 'especies/hamster.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mascota`
--

CREATE TABLE `mascota` (
  `codigo` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `edad` int(11) NOT NULL,
  `descripcion` longtext DEFAULT NULL,
  `peso_kg` decimal(5,2) NOT NULL,
  `dueño_id` varchar(12) NOT NULL,
  `especie_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mascota`
--

INSERT INTO `mascota` (`codigo`, `nombre`, `edad`, `descripcion`, `peso_kg`, `dueño_id`, `especie_id`) VALUES
(2, 'Max', 2, 'Sobrepeso', 20.00, '11.222.333-4', 3),
(4, 'copo', 3, 'perro coocker sin antecedentes medicos', 10.00, '76.984.831-9', 4),
(5, 'firulais', 3, 'sin historial medico', 12.00, '45.983.629-4', 4),
(6, 'goofy', 3, 'sin enfermedades grabes', 12.00, '45.983.629-4', 5),
(7, 'snoopy', 4, 'sin problemas medicos', 12.00, '35.765.297-3', 6),
(8, 'gaspar', 5, 'sin observaciones', 4.00, '12.098.567-4', 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `medicamento`
--

CREATE TABLE `medicamento` (
  `codigo` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `marca` varchar(50) NOT NULL,
  `edad_minima` int(11) NOT NULL,
  `fecha_emision` date NOT NULL,
  `fecha_vencimiento` date NOT NULL,
  `descripcion` longtext DEFAULT NULL,
  `foto` varchar(100) DEFAULT NULL,
  `especie_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `medicamento`
--

INSERT INTO `medicamento` (`codigo`, `nombre`, `marca`, `edad_minima`, `fecha_emision`, `fecha_vencimiento`, `descripcion`, `foto`, `especie_id`) VALUES
(2, 'furo-vite', 'MARSHALL', 2, '2025-08-19', '2027-09-20', 'no recetar a menores de 2 años', 'medicamentos/furo-vite_R1JgPKv.jpg.webp', 5),
(3, 'Meloxivet', 'DRAG PHARMA', 2, '2022-05-01', '2027-07-02', 'No recetar a menores de 2 años', 'medicamentos/Meloxivet_Bt8Jyjy.jpg', 2),
(4, 'METRICINA', 'DRAG PHARMA', 3, '2022-05-01', '2027-07-02', 'No recetar a menores de 3 años', 'medicamentos/METRICINA_iLEq5wu.jpg', 4),
(1324, 'mazuri', 'zoos', 1, '2022-05-12', '2027-05-12', 'Edad mínima recomendada 1 año', 'medicamentos/ac-16_mazuri_hamster.jpg', 8),
(12345, 'anti-parasit', 'beaphar', 1, '2025-05-12', '2027-05-12', 'Edad mínima recomendada de 1 año', 'medicamentos/anti-parasiet-en-gezondheid-voor-hamsters-en-dwerg.webp', 8),
(213476, 'EQUIFLEX', 'DRAG PHARMA', 2, '2022-05-19', '2027-05-19', 'Edad mínima recomendada 2 años', 'medicamentos/EQUIFLEX-NEXT-LEVEL.jpg', 2);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indices de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indices de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indices de la tabla `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indices de la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indices de la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`rut`);

--
-- Indices de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indices de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indices de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indices de la tabla `especie`
--
ALTER TABLE `especie`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `mascota`
--
ALTER TABLE `mascota`
  ADD PRIMARY KEY (`codigo`),
  ADD KEY `mascota_dueño_id_56ca12ca_fk_cliente_rut` (`dueño_id`),
  ADD KEY `mascota_especie_id_16670eee_fk_especie_id` (`especie_id`);

--
-- Indices de la tabla `medicamento`
--
ALTER TABLE `medicamento`
  ADD PRIMARY KEY (`codigo`),
  ADD KEY `medicamento_especie_id_f6efa27c_fk_especie_id` (`especie_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT de la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT de la tabla `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT de la tabla `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `especie`
--
ALTER TABLE `especie`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `mascota`
--
ALTER TABLE `mascota`
  MODIFY `codigo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Filtros para la tabla `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Filtros para la tabla `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Filtros para la tabla `mascota`
--
ALTER TABLE `mascota`
  ADD CONSTRAINT `mascota_dueño_id_56ca12ca_fk_cliente_rut` FOREIGN KEY (`dueño_id`) REFERENCES `cliente` (`rut`),
  ADD CONSTRAINT `mascota_especie_id_16670eee_fk_especie_id` FOREIGN KEY (`especie_id`) REFERENCES `especie` (`id`);

--
-- Filtros para la tabla `medicamento`
--
ALTER TABLE `medicamento`
  ADD CONSTRAINT `medicamento_especie_id_f6efa27c_fk_especie_id` FOREIGN KEY (`especie_id`) REFERENCES `especie` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
