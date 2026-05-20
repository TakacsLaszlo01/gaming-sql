CREATE TABLE `games` (
  `id` integer PRIMARY KEY,
  `title` varchar(255),
  `release` date,
  `genre_id` integer
);

CREATE TABLE `dlcs` (
  `game_id` integer,
  `dlc_id` integer,
  `title` varchar(255),
  PRIMARY KEY (`game_id`, `dlc_id`)
);

CREATE TABLE `genres` (
  `id` integer PRIMARY KEY,
  `title` varchar(255)
);

CREATE TABLE `categories` (
  `game_id` integer,
  `genre_id` integer,
  PRIMARY KEY (`game_id`, `genre_id`)
);

ALTER TABLE `dlcs` ADD FOREIGN KEY (`game_id`) REFERENCES `games` (`id`);

ALTER TABLE `categories` ADD FOREIGN KEY (`game_id`) REFERENCES `games` (`id`);

ALTER TABLE `categories` ADD FOREIGN KEY (`genre_id`) REFERENCES `genres` (`id`);
