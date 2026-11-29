CREATE DATABASE `rank`;
USE `rank`;

CREATE TABLE `rank`(
    id          serial primary key,
    rate        int default 0,
    create_at   timestamp default CURRENT_TIMESTAMP,
    update_at   timestamp default CURRENT_TIMESTAMP
);

INSERT INTO `rank` (rate) VALUES (11), (42), (9);

-- idからrateの実数値と何番目に大きいかを取得する
SELECT id, s_rank, rate FROM (
    SELECT
        id,
        RANK() OVER (ORDER BY rate DESC) AS s_rank,
        rate
    FROM `rank`
) AS t_rank WHERE id = 1;
-- =>
-- +----+--------+------+
-- | id | s_rank | rate |
-- +----+--------+------+
-- |  1 |      2 |   11 |
-- +----+--------+------+
