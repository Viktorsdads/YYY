-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3306
-- Время создания: Май 12 2026 г., 09:06
-- Версия сервера: 10.8.4-MariaDB
-- Версия PHP: 8.1.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `Туристическое агентство`
--

-- --------------------------------------------------------

--
-- Структура таблицы `Заявка`
--

CREATE TABLE `Заявка` (
  `id` int(11) NOT NULL,
  `Номер телефона` varchar(50) CHARACTER SET utf16 NOT NULL,
  `Эл. почта` varchar(50) CHARACTER SET utf16 NOT NULL,
  `Выбранный тур` varchar(50) CHARACTER SET utf16 NOT NULL,
  `Статус` text CHARACTER SET utf16 NOT NULL,
  `id пользователя` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `Заявка`
--
ALTER TABLE `Заявка`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id пользователя` (`id пользователя`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `Заявка`
--
ALTER TABLE `Заявка`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `Заявка`
--
ALTER TABLE `Заявка`
  ADD CONSTRAINT `заявка_ibfk_1` FOREIGN KEY (`id пользователя`) REFERENCES `Пользователь` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
