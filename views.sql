CREATE VIEW _dlc_counts_per_game AS
SELECT id, games.title AS game, Count(dlc_id) AS dlc_count FROM games
INNER JOIN dlcs ON (id = dlcs.game_id)
GROUP BY game, ORDER BY dlc_count;

CREATE VIEW _game_dlcs AS
SELECT games.id AS id, games.title AS game, dlcs.title AS dlc FROM games
LEFT JOIN dlcs ON (games.id = game_id)
LEFT JOIN _dlc_counts_per_game AS c ON (c.id = games.id)
ORDER BY dlc_count DESC;
