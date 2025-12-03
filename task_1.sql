INSERT INTO genres (name) VALUES 
('классическая'),
('поп'),
('рок');

INSERT INTO artists (name) VALUES 
('Иоганн Себастьян Бах'),
('Ваня Дмитриенко'),
('Леша Свик'),
('Виктор Цой');

SELECT artist_id, name 
FROM artists;

INSERT INTO albums (album_id, album_title, release_year, release_date) VALUES
(1, 'Хорошо темперированный клавир', 1722, '1722-01-01'),
(2, 'Параноик', 2023, '2023-05-10'),
(3, 'Инсомния', 2022, '2022-08-15'),
(4, 'Группа крови', 1988, '1988-05-24');

ALTER TABLE public.albums
ALTER COLUMN release_year TYPE char(4) 
USING (release_year || '-01-01')::char(4);

SELECT genre_id, name 
FROM genres;

INSERT INTO artist_genres (artist_id, genre_id) VALUES
(1, 1),  -- Бах — классическая
(2, 2),  -- Ваня Дмитриенко — поп
(3, 2),  -- Лёша Свик — поп
(4, 3);  -- Виктор Цой — рок

INSERT INTO tracks (track_id, track_title, time, album_id) VALUES
(1, 'Прелюдия до мажор', '00:01:58', 1),
(2, 'Фуга до мажор', '00:04:00', 1),
(3, 'Пицца', '00:02:36', 2),
(4, 'Ей нравится', '00:02:54', 3),
(5, 'Война', '00:04:00', 4),
(6, 'Группа крови', '00:03:55', 4);

INSERT INTO collections (collection_id, collection_title, release_year, release_date) VALUES
(1, 'Сборник классики', 2023, '2023-01-01'),
(2, 'Поп-хиты 2023', 2023, '2023-03-15'),
(3, 'Рок-легенды', 1988, '1988-07-01'),
(4, 'Микс года', 2023, '2023-12-31');

ALTER TABLE public.collections 
ALTER COLUMN release_year TYPE date 
USING (release_year || '-01-01')::date;

ALTER TABLE public.collections 
ALTER COLUMN release_year TYPE char(4) 
USING (release_year || '-01-01')::char(4);

INSERT INTO album_artists (album_id, artist_id) VALUES
(1, 1),  -- «Хорошо темперированный клавир» — Иоганн Себастьян Бах
(2, 2),  -- «Параноик» — Ваня Дмитриенко
(3, 3),  -- «Инсомния» — Лёша Свик
(4, 4);  -- «Группа крови» — Виктор Цой

INSERT INTO collections_tracks (collection_id, track_id) VALUES
-- Сборник классики (id=1)
(1, 1),  -- Прелюдия до мажор
(1, 2),  -- Фуга до мажор

-- Поп-хиты 2023 (id=2)
(2, 3),  -- Пицца (из альбома Параноик)
(2, 4),  -- Ей нравится (из альбома Инсомния),

-- Рок-легенды (id=3)
(3, 5),  -- Война (из альбома Группа крови)
(3, 6),  -- Группа крови (из альбома Группа крови),

-- Микс года (id=4) — объединяю треки разных жанров
(4, 1),  -- Прелюдия до мажор (классика)
(4, 3),  -- Пицца (поп)
(4, 5),  -- Война (рок)
(4, 6);  -- Группа крови (рок)

-- Проверяю таблицу collections
SELECT * 
FROM collections;

-- Проверяю таблицу album_artists
SELECT * 
FROM album_artists;

-- Проверяю таблицу collections_tracks
SELECT * 
FROM collections_tracks;