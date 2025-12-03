-- ЗАДАНИЕ 2 --
-- 1
SELECT track_title, time 
FROM tracks 
ORDER BY time DESC 
LIMIT 1;

-- 2
SELECT track_title 
FROM tracks 
WHERE time >= '00:03:30';

-- 3
SELECT collection_title -- изменить один сборник на 2000 год
FROM collections 
WHERE release_year BETWEEN 2018 and 2020;

UPDATE collections -- изменил "сборник классики" с 2023 на 2020
SET release_year = 2020
WHERE collection_id = 1;

ALTER TABLE collections -- изменил всё - таки тип столбца на int4
ALTER COLUMN release_year TYPE INTEGER 
USING CAST(release_year AS INTEGER);

SELECT collection_id, release_year -- проверка, только не пойму удобно ли это, что год выглядит как 2,020, а не 2020?
FROM collections 
WHERE collection_id = 1;

-- 4
SELECT name -- изменить одного артиста оставить только имя
FROM artists 
WHERE name NOT LIKE '% %';

UPDATE artists -- изменил с 'Иоганн Себастьян Бах' на 'Бах'
SET name = 'Бах'
WHERE artist_id = 1;

-- 5
SELECT track_title 
FROM tracks -- выбрать другой трек содержащий "мой" и изменить естественно time на этот трек
WHERE track_title LIKE '%мой%' 
   OR track_title LIKE '%my%';

UPDATE tracks -- много бы что пришлось изменить, просто дописал к треку слово "мой"
SET track_title = 'Ей нравится мой'
WHERE track_id = 4;





-- ЗАДАНИЕ 3 --
-- 1
SELECT 
    g.name AS genre_name,
    COUNT(a.artist_id) AS number_of_artists
FROM 
    genres g
LEFT JOIN 
    artist_genres ag ON g.genre_id = ag.genre_id
LEFT JOIN 
    artists a ON ag.artist_id = a.artist_id
GROUP BY 
    g.name
ORDER BY 
    number_of_artists DESC;

-- 2
SELECT -- изменить в таблице albums type release_year с char(4) на int4
    COUNT(t.track_id) AS total_tracks
FROM 
    tracks t
JOIN 
    albums a ON t.album_id = a.album_id
WHERE 
    a.release_year BETWEEN 2019 AND 2020;

ALTER TABLE albums -- изменил тип столбца на int4
ALTER COLUMN release_year TYPE INTEGER 
USING CAST(release_year AS INTEGER);

-- 3
SELECT 
    a.album_title,
    AVG(EXTRACT(EPOCH FROM t.time)) AS avg_duration_seconds
FROM 
    albums a
JOIN 
    tracks t ON a.album_id = t.album_id
GROUP BY 
    a.album_title
ORDER BY 
    avg_duration_seconds DESC;

-- 4
SELECT 
    a.name AS artist_name
FROM 
    artists a
LEFT JOIN 
    album_artists aa ON a.artist_id = aa.artist_id
LEFT JOIN 
    albums al ON aa.album_id = al.album_id
WHERE 
    al.release_year != 2020 OR al.release_year IS NULL
GROUP BY 
    a.name;

-- 5
SELECT 
    c.collection_title
FROM 
    collections c
JOIN 
    collections_tracks ct ON c.collection_id = ct.collection_id
JOIN 
    tracks t ON ct.track_id = t.track_id
JOIN 
    albums al ON t.album_id = al.album_id
JOIN 
    album_artists aa ON al.album_id = aa.album_id
JOIN 
    artists ar ON aa.artist_id = ar.artist_id
WHERE 
    ar.name = 'Ваня Дмитриенко';





-- ЗАДАНИЕ 4 --
    -- 1
SELECT DISTINCT a.album_title
FROM albums a
JOIN album_artists aa ON a.album_id = aa.album_id
JOIN artists ar ON aa.artist_id = ar.artist_id
JOIN artist_genres ag ON ar.artist_id = ag.artist_id
JOIN genres g ON ag.genre_id = g.genre_id
GROUP BY a.album_id, a.album_title
HAVING COUNT(DISTINCT g.genre_id) > 1;

INSERT INTO artist_genres (artist_id, genre_id)
VALUES (4, 2);

-- 2
SELECT t.track_title -- добавить трек к любому альбому
FROM tracks t
LEFT JOIN collections_tracks ct ON t.track_id = ct.track_id
WHERE ct.collection_id IS NULL;

INSERT INTO tracks (track_id, track_title, time, album_id)
VALUES (7, 'Звезда по имени солнце', '00:03:46', 4);

SELECT t.track_title
FROM tracks t
LEFT JOIN collections_tracks ct ON t.track_id = ct.track_id;

SELECT COUNT(*) FROM collections_tracks;

SELECT     -- Проверка, что нет трека 'Звезда по имени солнце' в сборниках
  t.track_title,
  ct.collection_id,
  ct.track_id
FROM tracks t
LEFT JOIN collections_tracks ct ON t.track_id = ct.track_id
ORDER BY ct.collection_id IS NULL, t.track_title;


-- 3
SELECT ar.name AS artist_name, t.track_title, t.time
FROM tracks t
JOIN albums a ON t.album_id = a.album_id  -- прямая связь tracks - albums
JOIN album_artists aa ON a.album_id = aa.album_id
JOIN artists ar ON aa.artist_id = ar.artist_id
WHERE t.time = (SELECT MIN(time) FROM tracks);


--4
WITH album_track_count AS (
    SELECT a.album_id, a.album_title, COUNT(t.track_id) AS track_count
    FROM albums a
    LEFT JOIN tracks t ON a.album_id = t.album_id  -- прямая связь
    GROUP BY a.album_id, a.album_title
)
SELECT album_title, track_count
FROM album_track_count
WHERE track_count = (SELECT MIN(track_count) FROM album_track_count);

-- для выполнения этого задания шел снизу вверх, я так понял так задуманно