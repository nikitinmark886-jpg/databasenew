-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Хост: MySQL-8.4
-- Время создания: Дек 07 2026 г., 14:27
-- Версия сервера: 8.4.4
-- Версия PHP: 8.4.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `261026`
--

-- --------------------------------------------------------

--
-- Структура таблицы `Drones`
--

CREATE TABLE `Drones` (
  `drone_id` int UNSIGNED NOT NULL,
  `model` varchar(50) NOT NULL,
  `serial_number` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `Drones`
--

INSERT INTO `Drones` (`drone_id`, `model`, `serial_number`) VALUES
(1, 'DJI Mavic 3', 'SN-DJI-001'),
(2, 'Autel EVO II', 'SN-AUT-002'),
(3, 'DJI Mini 3', 'SN-DJI-003'),
(4, 'FPV Freestyle', 'SN-FPV-004'),
(14, 'Геоскан Пионер', 'GSP-2026-001');

-- --------------------------------------------------------

--
-- Структура таблицы `Flights`
--

CREATE TABLE `Flights` (
  `flight_id` int UNSIGNED NOT NULL,
  `drone_id` int UNSIGNED NOT NULL,
  `route_id` int UNSIGNED NOT NULL,
  `flight_date` datetime NOT NULL,
  `operator_name` varchar(100) NOT NULL,
  `weather_notes` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `Flights`
--

INSERT INTO `Flights` (`flight_id`, `drone_id`, `route_id`, `flight_date`, `operator_name`, `weather_notes`) VALUES
(1, 1, 1, '2026-10-27 10:00:00', 'Иванов И.И.', 'Ветер 3 м/с, видимость 10 км'),
(2, 2, 2, '2026-10-27 11:30:00', 'Петров П.П.', 'Ветер 5 м/с, видимость 8 км'),
(3, 3, 3, '2026-10-28 09:15:00', 'Сидоров С.С.', 'Ясно, ветер 2 м/с'),
(4, 1, 4, '2026-10-28 14:00:00', 'Иванов И.И.', 'Облачно, ветер 4 м/с'),
(5, 4, 5, '2026-10-29 16:30:00', 'Кузнецов К.К.', 'Ветер 6 м/с, порывы');

-- --------------------------------------------------------

--
-- Структура таблицы `Routes`
--

CREATE TABLE `Routes` (
  `route_id` int UNSIGNED NOT NULL,
  `route_name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `Routes`
--

INSERT INTO `Routes` (`route_id`, `route_name`, `description`) VALUES
(1, 'Учебный квадрат А', 'Базовый облет по квадрату'),
(2, 'Облет препятствия', 'Тест облета высотного здания'),
(3, 'Периметр площадки', 'Мониторинг охраны'),
(4, 'Линейный маршрут', 'Патрулирование дороги'),
(5, 'FPV-трасса', 'Гоночная трасса с воротами'),
(6, 'Учебный квадрат А', 'Базовый облет по квадрату'),
(7, 'Облет препятствия', 'Тест облета высотного здания'),
(8, 'Периметр площадки', 'Мониторинг охраны'),
(9, 'Линейный маршрут', 'Патрулирование дороги'),
(10, 'FPV-трасса', 'Гоночная трасса с воротами');

-- --------------------------------------------------------

--
-- Структура таблицы `Telemetry`
--

CREATE TABLE `Telemetry` (
  `telemetry_id` int UNSIGNED NOT NULL,
  `flight_id` int UNSIGNED NOT NULL,
  `drone_id` int UNSIGNED NOT NULL,
  `recorded_at` datetime NOT NULL,
  `latitude` decimal(10,6) NOT NULL,
  `longitude` decimal(10,6) NOT NULL,
  `altitude_m` smallint UNSIGNED NOT NULL,
  `speed_ms` decimal(5,2) NOT NULL,
  `battery_percent` tinyint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `Waypoints`
--

CREATE TABLE `Waypoints` (
  `waypoint_id` int UNSIGNED NOT NULL,
  `route_id` int UNSIGNED NOT NULL,
  `sequence_num` smallint UNSIGNED NOT NULL,
  `latitude` decimal(10,6) NOT NULL,
  `longitude` decimal(10,6) NOT NULL,
  `altitude_m` smallint UNSIGNED NOT NULL DEFAULT '0',
  `speed_ms` decimal(5,2) NOT NULL DEFAULT '0.00',
  `action` varchar(20) NOT NULL
) ;

--
-- Дамп данных таблицы `Waypoints`
--

INSERT INTO `Waypoints` (`waypoint_id`, `route_id`, `sequence_num`, `latitude`, `longitude`, `altitude_m`, `speed_ms`, `action`) VALUES
(1, 1, 1, 55.755800, 37.617300, 0, 0.00, 'Взлёт'),
(2, 1, 2, 55.756000, 37.618000, 50, 5.00, 'Фото'),
(3, 1, 3, 55.756500, 37.619000, 80, 5.00, 'Фото'),
(4, 1, 4, 55.755800, 37.617300, 0, 0.00, 'Посадка'),
(5, 2, 1, 55.760000, 37.620000, 0, 0.00, 'Взлёт'),
(6, 2, 2, 55.761000, 37.621000, 100, 3.00, 'Облет'),
(7, 2, 3, 55.762000, 37.622500, 60, 4.00, 'Фото'),
(8, 2, 4, 55.760000, 37.620000, 0, 0.00, 'Посадка'),
(9, 3, 1, 55.700000, 37.600000, 0, 0.00, 'Взлёт'),
(10, 3, 2, 55.701000, 37.600000, 100, 6.00, 'Мониторинг'),
(11, 3, 3, 55.701000, 37.601000, 100, 6.00, 'Мониторинг'),
(12, 3, 4, 55.700000, 37.601000, 100, 6.00, 'Мониторинг'),
(13, 3, 5, 55.700000, 37.600000, 0, 0.00, 'Посадка'),
(14, 4, 1, 55.800000, 37.500000, 0, 0.00, 'Взлёт'),
(15, 4, 2, 55.810000, 37.520000, 120, 10.00, 'Линейный'),
(16, 4, 3, 55.820000, 37.540000, 120, 10.00, 'Линейный'),
(17, 4, 4, 55.830000, 37.560000, 120, 10.00, 'Линейный'),
(18, 4, 5, 55.800000, 37.500000, 0, 0.00, 'Посадка'),
(19, 5, 1, 55.900000, 37.400000, 0, 0.00, 'Взлёт'),
(20, 5, 2, 55.901000, 37.401000, 30, 15.00, 'Ворота'),
(21, 5, 3, 55.902000, 37.402000, 20, 15.00, 'Ворота'),
(22, 5, 4, 55.900000, 37.400000, 0, 0.00, 'Посадка');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `Drones`
--
ALTER TABLE `Drones`
  ADD PRIMARY KEY (`drone_id`),
  ADD UNIQUE KEY `serial_number` (`serial_number`);

--
-- Индексы таблицы `Flights`
--
ALTER TABLE `Flights`
  ADD PRIMARY KEY (`flight_id`),
  ADD KEY `fk_flight_drone` (`drone_id`),
  ADD KEY `fk_flight_route` (`route_id`);

--
-- Индексы таблицы `Routes`
--
ALTER TABLE `Routes`
  ADD PRIMARY KEY (`route_id`);

--
-- Индексы таблицы `Telemetry`
--
ALTER TABLE `Telemetry`
  ADD PRIMARY KEY (`telemetry_id`),
  ADD KEY `fk_telemetry_flight` (`flight_id`),
  ADD KEY `fk_telemetry_drone` (`drone_id`);

--
-- Индексы таблицы `Waypoints`
--
ALTER TABLE `Waypoints`
  ADD PRIMARY KEY (`waypoint_id`),
  ADD UNIQUE KEY `uq_route_seq` (`route_id`,`sequence_num`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `Drones`
--
ALTER TABLE `Drones`
  MODIFY `drone_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT для таблицы `Flights`
--
ALTER TABLE `Flights`
  MODIFY `flight_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `Routes`
--
ALTER TABLE `Routes`
  MODIFY `route_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT для таблицы `Telemetry`
--
ALTER TABLE `Telemetry`
  MODIFY `telemetry_id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `Waypoints`
--
ALTER TABLE `Waypoints`
  MODIFY `waypoint_id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `Flights`
--
ALTER TABLE `Flights`
  ADD CONSTRAINT `fk_flight_drone` FOREIGN KEY (`drone_id`) REFERENCES `Drones` (`drone_id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `fk_flight_route` FOREIGN KEY (`route_id`) REFERENCES `Routes` (`route_id`) ON DELETE RESTRICT;

--
-- Ограничения внешнего ключа таблицы `Telemetry`
--
ALTER TABLE `Telemetry`
  ADD CONSTRAINT `fk_telemetry_drone` FOREIGN KEY (`drone_id`) REFERENCES `Drones` (`drone_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_telemetry_flight` FOREIGN KEY (`flight_id`) REFERENCES `Flights` (`flight_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `Waypoints`
--
ALTER TABLE `Waypoints`
  ADD CONSTRAINT `fk_wp_route` FOREIGN KEY (`route_id`) REFERENCES `Routes` (`route_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
