-- ============================================================================
-- StreamDB Seed Data (PostgreSQL 12+)
-- Real-world music catalog + realistic billing, playback, and ad telemetry
-- ============================================================================

BEGIN;
SET search_path TO streamdb;

-- ============================================================================
-- 1. SUBSCRIPTION PLANS (12 plans across 6 currencies)
-- ============================================================================

INSERT INTO subscription_plans
    (plan_id, plan_name, duration_value, duration_unit, currency, price, country_code, ad_supported, ad_threshold, is_active)
VALUES
    (1,  'Free',              1,  'month', 'INR',    0.00, 'IN', TRUE,  3,    TRUE),
    (2,  'Individual Monthly',1,  'month', 'INR',  119.00, 'IN', FALSE, NULL, TRUE),
    (3,  'Individual Annual', 1,  'year',  'INR', 1189.00, 'IN', FALSE, NULL, TRUE),
    (4,  'Family Monthly',    1,  'month', 'INR',  179.00, 'IN', FALSE, NULL, TRUE),
    (5,  'Free',              1,  'month', 'USD',    0.00, 'US', TRUE,  4,    TRUE),
    (6,  'Student Ad-Lite',   1,  'month', 'USD',    4.99, 'US', TRUE,  8,    TRUE),
    (7,  'Individual Monthly',1,  'month', 'USD',   11.99, 'US', FALSE, NULL, TRUE),
    (8,  'Individual Annual', 1,  'year',  'USD',  119.00, 'US', FALSE, NULL, TRUE),
    (9,  'Individual Monthly',1,  'month', 'GBP',   10.99, 'GB', FALSE, NULL, TRUE),
    (10, 'Individual Monthly',1,  'month', 'EUR',   10.99, 'DE', FALSE, NULL, TRUE),
    (11, 'Individual Monthly',1,  'month', 'JPY',  980.00, 'JP', FALSE, NULL, TRUE),
    (12, 'Legacy Basic',      1,  'month', 'USD',    5.99, 'US', TRUE,  6,    FALSE);

-- ============================================================================
-- 2. LABELS (12 real-world record labels)
-- ============================================================================

INSERT INTO labels (label_id, label_name, country_code, headquarters, founded_year) VALUES
    (1,  'T-Series',              'IN', 'Noida / Mumbai', 1983),
    (2,  'Sony Music Entertainment','US','New York',      1929),
    (3,  'Universal Music Group', 'US', 'Santa Monica',   1934),
    (4,  'Republic Records',      'US', 'New York',       1995),
    (5,  'Columbia Records',      'US', 'New York',       1887),
    (6,  'Interscope Records',    'US', 'Santa Monica',   1990),
    (7,  'Warner Records',        'US', 'Los Angeles',    1958),
    (8,  'Atlantic Records',      'US', 'New York',       1947),
    (9,  'Def Jam Recordings',    'US', 'New York',       1984),
    (10, 'Avex Trax',             'JP', 'Tokyo',          1990),
    (11, 'Nuclear Blast',         'DE', 'Donzdorf',       1987),
    (12, 'Big Hit Music',         'KR', 'Seoul',          2005);

-- ============================================================================
-- 3. GENRES & HIERARCHY (20 genres, 14 DAG edges for recursive CTEs)
-- ============================================================================

INSERT INTO genres (genre_id, name) VALUES
    (1,  'Pop'),
    (2,  'Rock'),
    (3,  'Hip Hop'),
    (4,  'Electronic'),
    (5,  'R&B'),
    (6,  'Jazz'),
    (7,  'Classical'),
    (8,  'Bollywood'),
    (9,  'Punjabi'),
    (10, 'K-Pop'),
    (11, 'J-Pop'),
    (12, 'Latin'),
    (13, 'Indie'),
    (14, 'Alternative'),
    (15, 'Metal'),
    (16, 'Synthwave'),
    (17, 'EDM'),
    (18, 'Soul'),
    (19, 'Acoustic'),
    (20, 'Soundtrack');

INSERT INTO genre_hierarchy (parent_genre_id, child_genre_id) VALUES
    (1,  8),   -- Pop -> Bollywood
    (1,  10),  -- Pop -> K-Pop
    (1,  11),  -- Pop -> J-Pop
    (1,  13),  -- Pop -> Indie
    (1,  19),  -- Pop -> Acoustic
    (2,  14),  -- Rock -> Alternative
    (2,  15),  -- Rock -> Metal
    (2,  13),  -- Rock -> Indie
    (3,  9),   -- Hip Hop -> Punjabi
    (4,  16),  -- Electronic -> Synthwave
    (4,  17),  -- Electronic -> EDM
    (5,  18),  -- R&B -> Soul
    (8,  20),  -- Bollywood -> Soundtrack
    (11, 15);  -- J-Pop -> Metal (Babymetal-style crossover)

-- ============================================================================
-- 4. ARTISTS (30 real-world artists)
-- ============================================================================

INSERT INTO artists (artist_id, name, country_code, debut_year) VALUES
    (1,  'Arijit Singh',       'IN', 2005),
    (2,  'Shreya Ghoshal',     'IN', 2000),
    (3,  'A. R. Rahman',       'IN', 1992),
    (4,  'Pritam',             'IN', 2001),
    (5,  'Diljit Dosanjh',     'IN', 2002),
    (6,  'Badshah',            'IN', 2006),
    (7,  'Taylor Swift',       'US', 2006),
    (8,  'The Weeknd',         'CA', 2010),
    (9,  'Ed Sheeran',         'GB', 2011),
    (10, 'Drake',              'CA', 2006),
    (11, 'Billie Eilish',      'US', 2015),
    (12, 'Dua Lipa',           'GB', 2014),
    (13, 'Adele',              'GB', 2006),
    (14, 'Coldplay',           'GB', 1996),
    (15, 'Post Malone',        'US', 2011),
    (16, 'Bruno Mars',         'US', 2004),
    (17, 'Kendrick Lamar',     'US', 2004),
    (18, 'Daft Punk',          'FR', 1993),
    (19, 'Kavinsky',           'FR', 2005),
    (20, 'Rammstein',          'DE', 1994),
    (21, 'Babymetal',          'JP', 2010),
    (22, 'LiSA',               'JP', 2005),
    (23, 'BTS',                'KR', 2013),
    (24, 'Miles Davis',        'US', 1944),
    (25, 'Arctic Monkeys',     'GB', 2002),
    (26, 'Imagine Dragons',    'US', 2008),
    (27, 'Linkin Park',        'US', 1996),
    (28, 'SZA',                'US', 2011),
    (29, 'Bad Bunny',          'PR', 2016),
    (30, 'AP Dhillon',         'CA', 2019);

-- ============================================================================
-- 5. ALBUMS (28 real-world albums with label_id on album)
-- ============================================================================

INSERT INTO albums (album_id, name, release_year, edition, artist_id, label_id) VALUES
    (1,  'Aashiqui 2',               2013, 'Original',  1,  1),
    (2,  'Brahmastra',               2022, 'Original',  4,  2),
    (3,  'Rockstar',                 2011, 'Original',  3,  1),
    (4,  'Dil Se..',                 1998, 'Original',  3,  1),
    (5,  'G.O.A.T.',                 2020, 'Standard',  5,  1),
    (6,  'Ae Dil Hai Mushkil',       2016, 'Original',  4,  2),
    (7,  '1989',                     2014, 'Deluxe',    7,  4),
    (8,  'Midnights',                2022, 'Standard',  7,  4),
    (9,  'After Hours',              2020, 'Standard',  8,  4),
    (10, 'Starboy',                  2016, 'Standard',  8,  4),
    (11, 'Divide',                   2017, 'Deluxe',    9,  7),
    (12, 'Scorpion',                 2018, 'Standard',  10, 4),
    (13, 'When We All Fall Asleep',  2019, 'Standard',  11, 6),
    (14, 'Future Nostalgia',         2020, 'Standard',  12, 7),
    (15, '21',                       2011, 'Standard',  13, 5),
    (16, 'Parachutes',               2000, 'Standard',  14, 7),
    (17, 'Hollywood''s Bleeding',    2019, 'Standard',  15, 4),
    (18, '24K Magic',                2016, 'Standard',  16, 8),
    (19, 'DAMN.',                    2017, 'Standard',  17, 6),
    (20, 'Random Access Memories',   2013, 'Standard',  18, 5),
    (21, 'Outrun',                   2013, 'Standard',  19, 3),
    (22, 'Sehnsucht',                1997, 'Original',  20, 11),
    (23, 'Babymetal',                2014, 'Original',  21, 10),
    (24, 'LEO-NiNE',                 2020, 'Original',  22, 2),
    (25, 'Map of the Soul: 7',       2020, 'Standard',  23, 12),
    (26, 'Kind of Blue',             1959, 'Remaster',  24, 5),
    (27, 'AM',                       2013, 'Standard',  25, 3),
    (28, 'Hybrid Theory',            2000, 'Original',  27, 7);

-- ============================================================================
-- 6. SONGS (64 real-world tracks + standalone singles with album_id = NULL)
-- ============================================================================

INSERT INTO songs (song_id, title, duration_sec, album_id, track_number, release_year, language, is_explicit) VALUES
    -- Bollywood / Indian
    (1,  'Tum Hi Ho',                262, 1,  1, 2013, 'Hindi',    FALSE),
    (2,  'Chahun Main Ya Naa',       304, 1,  3, 2013, 'Hindi',    FALSE),
    (3,  'Sunn Raha Hai',            390, 1,  2, 2013, 'Hindi',    FALSE),
    (4,  'Kesariya',                 268, 2,  1, 2022, 'Hindi',    FALSE),
    (5,  'Deva Deva',                279, 2,  2, 2022, 'Hindi',    FALSE),
    (6,  'Nadaan Parindey',          386, 3,  8, 2011, 'Hindi',    FALSE),
    (7,  'Kun Faya Kun',             473, 3,  5, 2011, 'Hindi',    FALSE),
    (8,  'Chaiyya Chaiyya',          414, 4,  1, 1998, 'Hindi',    FALSE),
    (9,  'G.O.A.T.',                 223, 5,  2, 2020, 'Punjabi',  FALSE),
    (10, 'Born to Shine',            213, 5,  3, 2020, 'Punjabi',  FALSE),
    (11, 'Channa Mereya',            289, 6,  4, 2016, 'Hindi',    FALSE),
    (12, 'Bulleya',                  349, 6,  2, 2016, 'Hindi',    FALSE),
    (13, 'Brown Munde',              254, NULL, NULL, 2020, 'Punjabi', FALSE),
    (14, 'Excuses',                  176, NULL, NULL, 2020, 'Punjabi', FALSE),
    (15, 'DJ Waley Babu',            174, NULL, NULL, 2015, 'Hindi',   FALSE),
    -- Taylor Swift
    (16, 'Blank Space',              231, 7,  2, 2014, 'English',  FALSE),
    (17, 'Shake It Off',             219, 7,  6, 2014, 'English',  FALSE),
    (18, 'Style',                    231, 7,  3, 2014, 'English',  FALSE),
    (19, 'Anti-Hero',                200, 8,  3, 2022, 'English',  FALSE),
    (20, 'Lavender Haze',            202, 8,  1, 2022, 'English',  TRUE),
    -- The Weeknd
    (21, 'Blinding Lights',          200, 9,  9, 2019, 'English',  FALSE),
    (22, 'Save Your Tears',          215, 9, 11, 2020, 'English',  FALSE),
    (23, 'After Hours',              361, 9, 13, 2020, 'English',  FALSE),
    (24, 'Starboy',                  230, 10, 1, 2016, 'English',  TRUE),
    (25, 'I Feel It Coming',         269, 10,18, 2016, 'English',  FALSE),
    -- Ed Sheeran
    (26, 'Shape of You',             233, 11, 4, 2017, 'English',  FALSE),
    (27, 'Perfect',                  263, 11, 5, 2017, 'English',  FALSE),
    (28, 'Castle on the Hill',       261, 11, 2, 2017, 'English',  FALSE),
    -- Drake
    (29, 'God''s Plan',              198, 12, 5, 2018, 'English',  TRUE),
    (30, 'In My Feelings',           217, 12,18, 2018, 'English',  TRUE),
    -- Billie Eilish
    (31, 'bad guy',                  194, 13, 2, 2019, 'English',  FALSE),
    (32, 'bury a friend',            193, 13,10, 2019, 'English',  FALSE),
    -- Dua Lipa
    (33, 'Don''t Start Now',         183, 14, 2, 2019, 'English',  FALSE),
    (34, 'Levitating',               203, 14, 5, 2020, 'English',  FALSE),
    (35, 'Physical',                 193, 14, 4, 2020, 'English',  FALSE),
    -- Adele
    (36, 'Rolling in the Deep',      228, 15, 1, 2010, 'English',  FALSE),
    (37, 'Someone Like You',         285, 15,11, 2011, 'English',  FALSE),
    -- Coldplay
    (38, 'Yellow',                   266, 16, 5, 2000, 'English',  FALSE),
    (39, 'Sparks',                   227, 16, 4, 2000, 'English',  FALSE),
    (40, 'Fix You',                  295, NULL, NULL, 2005, 'English', FALSE),
    -- Post Malone
    (41, 'Circles',                  215, 17, 6, 2019, 'English',  FALSE),
    (42, 'Sunflower',                158, 17,12, 2018, 'English',  FALSE),
    -- Bruno Mars
    (43, '24K Magic',                226, 18, 1, 2016, 'English',  FALSE),
    (44, 'That''s What I Like',      206, 18, 4, 2016, 'English',  FALSE),
    -- Kendrick Lamar / SZA
    (45, 'HUMBLE.',                  177, 19, 8, 2017, 'English',  TRUE),
    (46, 'LOYALTY.',                 227, 19, 6, 2017, 'English',  TRUE),
    (47, 'All The Stars',            232, NULL, NULL, 2018, 'English', TRUE),
    -- Daft Punk / Kavinsky
    (48, 'Get Lucky',                249, 20, 8, 2013, 'English',  FALSE),
    (49, 'Instant Crush',            337, 20, 5, 2013, 'English',  FALSE),
    (50, 'Nightcall',                258, 21, 5, 2010, 'English',  FALSE),
    (51, 'Pacific Coast Highway',    379, 21, 9, 2010, 'English',  FALSE),
    -- Rammstein / Babymetal / LiSA / BTS
    (52, 'Du Hast',                  234, 22, 5, 1997, 'German',   FALSE),
    (53, 'Engel',                    264, 22, 2, 1997, 'German',   FALSE),
    (54, 'Gimme Chocolate!!',        225, 23, 5, 2014, 'Japanese', FALSE),
    (55, 'Megitsune',                248, 23, 2, 2013, 'Japanese', FALSE),
    (56, 'Gurenge',                  236, 24, 2, 2019, 'Japanese', FALSE),
    (57, 'ON',                       246, 25,11, 2020, 'Korean',   FALSE),
    (58, 'Dynamite',                 199, NULL, NULL, 2020, 'English', FALSE),
    -- Jazz / Rock / Alt / Latin
    (59, 'So What',                  562, 26, 1, 1959, 'English',  FALSE),
    (60, 'Blue in Green',            337, 26, 3, 1959, 'English',  FALSE),
    (61, 'Do I Wanna Know?',         272, 27, 1, 2013, 'English',  FALSE),
    (62, 'R U Mine?',                201, 27, 2, 2012, 'English',  FALSE),
    (63, 'In the End',               216, 28, 8, 2000, 'English',  FALSE),
    (64, 'Tití Me Preguntó',         243, NULL, NULL, 2022, 'Spanish', TRUE);

-- ============================================================================
-- 7. SUNG_BY (with primary / featured / producer roles)
-- ============================================================================

INSERT INTO sung_by (song_id, artist_id, role) VALUES
    (1, 1, 'primary'),
    (2, 1, 'primary'),
    (3, 2, 'primary'),
    (4, 1, 'primary'), (4, 4, 'producer'),
    (5, 1, 'primary'), (5, 4, 'producer'),
    (6, 3, 'primary'), (6, 3, 'producer'),
    (7, 3, 'primary'), (7, 3, 'producer'),
    (8, 3, 'primary'), (8, 3, 'producer'),
    (9, 5, 'primary'),
    (10, 5, 'primary'),
    (11, 1, 'primary'), (11, 4, 'producer'),
    (12, 4, 'producer'), (12, 1, 'featured'),
    (13, 30, 'primary'),
    (14, 30, 'primary'),
    (15, 6, 'primary'),
    (16, 7, 'primary'),
    (17, 7, 'primary'),
    (18, 7, 'primary'),
    (19, 7, 'primary'),
    (20, 7, 'primary'),
    (21, 8, 'primary'),
    (22, 8, 'primary'),
    (23, 8, 'primary'),
    (24, 8, 'primary'), (24, 18, 'featured'), (24, 18, 'producer'),
    (25, 8, 'primary'), (25, 18, 'featured'), (25, 18, 'producer'),
    (26, 9, 'primary'),
    (27, 9, 'primary'),
    (28, 9, 'primary'),
    (29, 10, 'primary'),
    (30, 10, 'primary'),
    (31, 11, 'primary'),
    (32, 11, 'primary'),
    (33, 12, 'primary'),
    (34, 12, 'primary'),
    (35, 12, 'primary'),
    (36, 13, 'primary'),
    (37, 13, 'primary'),
    (38, 14, 'primary'),
    (39, 14, 'primary'),
    (40, 14, 'primary'),
    (41, 15, 'primary'),
    (42, 15, 'primary'),
    (43, 16, 'primary'),
    (44, 16, 'primary'),
    (45, 17, 'primary'),
    (46, 17, 'primary'),
    (47, 17, 'primary'), (47, 28, 'featured'),
    (48, 18, 'primary'),
    (49, 18, 'primary'),
    (50, 19, 'primary'),
    (51, 19, 'primary'),
    (52, 20, 'primary'),
    (53, 20, 'primary'),
    (54, 21, 'primary'),
    (55, 21, 'primary'),
    (56, 22, 'primary'),
    (57, 23, 'primary'),
    (58, 23, 'primary'),
    (59, 24, 'primary'),
    (60, 24, 'primary'),
    (61, 25, 'primary'),
    (62, 25, 'primary'),
    (63, 27, 'primary'),
    (64, 29, 'primary');

-- ============================================================================
-- 8. CLASSIFICATION (multi-genre mappings)
-- ============================================================================

INSERT INTO classification (song_id, genre_id) VALUES
    (1, 8), (1, 20), (2, 8), (3, 8), (3, 19),
    (4, 8), (4, 1),  (5, 8), (5, 20),
    (6, 8), (6, 2),  (7, 8), (7, 18), (8, 8), (8, 20),
    (9, 9), (9, 3),  (10, 9), (10, 3),
    (11, 8), (11, 19), (12, 8), (12, 2),
    (13, 9), (13, 3), (14, 9), (14, 1), (15, 3), (15, 8),
    (16, 1), (17, 1), (18, 1), (19, 1), (19, 13), (20, 1), (20, 5),
    (21, 1), (21, 16), (22, 1), (22, 16), (23, 5), (23, 16),
    (24, 5), (24, 4), (25, 5), (25, 4),
    (26, 1), (27, 1), (27, 19), (28, 1), (28, 2),
    (29, 3), (30, 3), (30, 5),
    (31, 1), (31, 14), (32, 14), (32, 4),
    (33, 1), (34, 1), (34, 17), (35, 1), (35, 4),
    (36, 18), (36, 1), (37, 18), (37, 19),
    (38, 14), (38, 2), (39, 13), (39, 19), (40, 14), (40, 2),
    (41, 1), (41, 2), (42, 3), (42, 1),
    (43, 5), (43, 1), (44, 5), (44, 18),
    (45, 3), (46, 3), (46, 5), (47, 3), (47, 5), (47, 20),
    (48, 4), (48, 1), (49, 4), (49, 13),
    (50, 16), (50, 4), (51, 16), (51, 4),
    (52, 15), (52, 2), (53, 15), (53, 2),
    (54, 15), (54, 11), (55, 15), (55, 11),
    (56, 11), (56, 2), (57, 10), (57, 1), (58, 10), (58, 1),
    (59, 6), (60, 6), (61, 14), (61, 2), (62, 14), (62, 2),
    (63, 2), (63, 15), (64, 12), (64, 3);

-- ============================================================================
-- 9. USERS (40 users, clean sequential IDs 1..40, role only — tier is derived)
-- ============================================================================

INSERT INTO users (user_id, user_name, email, password_hash, country_code, role, registered_at) VALUES
    (1,  'Aarav Patel',       'aarav.patel@example.com',      '$2b$10$seedhash01', 'IN', 'user',  '2024-01-10 09:00:00+05:30'),
    (2,  'Aditi Rao',         'aditi.rao@example.com',        '$2b$10$seedhash02', 'IN', 'user',  '2024-02-14 10:15:00+05:30'),
    (3,  'Kabir Mehta',       'kabir.mehta@example.com',      '$2b$10$seedhash03', 'IN', 'user',  '2024-03-01 11:30:00+05:30'),
    (4,  'Riya Sharma',       'riya.sharma@example.com',      '$2b$10$seedhash04', 'IN', 'user',  '2024-04-05 14:20:00+05:30'),
    (5,  'Mehul Jain',        'mehul.jain@example.com',       '$2b$10$seedhash05', 'IN', 'user',  '2024-05-12 08:45:00+05:30'),
    (6,  'Maya Iyer',         'maya.iyer@example.com',        '$2b$10$seedhash06', 'IN', 'user',  '2024-06-18 16:00:00+05:30'),
    (7,  'Esha Nair',         'esha.nair@example.com',        '$2b$10$seedhash07', 'IN', 'user',  '2024-07-22 12:00:00+05:30'),
    (8,  'Vivek Patel',       'vivek.patel@example.com',      '$2b$10$seedhash08', 'IN', 'user',  '2024-08-10 19:30:00+05:30'),
    (9,  'Simran Kaur',       'simran.kaur@example.com',      '$2b$10$seedhash09', 'IN', 'user',  '2024-09-03 07:45:00+05:30'),
    (10, 'Rohan Das',         'rohan.das@example.com',        '$2b$10$seedhash10', 'IN', 'user',  '2024-10-15 21:10:00+05:30'),
    (11, 'Ananya Verma',      'ananya.verma@example.com',     '$2b$10$seedhash11', 'IN', 'user',  '2024-11-01 13:00:00+05:30'),
    (12, 'Karan Shah',        'karan.shah@example.com',       '$2b$10$seedhash12', 'IN', 'admin', '2024-01-01 00:00:00+05:30'),
    (13, 'Ishita Jain',       'ishita.jain@example.com',      '$2b$10$seedhash13', 'IN', 'user',  '2025-01-20 15:30:00+05:30'),
    (14, 'Manav Singh',       'manav.singh@example.com',      '$2b$10$seedhash14', 'IN', 'user',  '2025-02-11 18:00:00+05:30'),
    (15, 'Tanvi Shah',        'tanvi.shah@example.com',       '$2b$10$seedhash15', 'IN', 'user',  '2025-03-08 09:20:00+05:30'),
    (16, 'John Smith',        'john.smith@example.com',       '$2b$10$seedhash16', 'US', 'user',  '2024-01-25 10:00:00-05:00'),
    (17, 'Ryan Cooper',       'ryan.cooper@example.com',      '$2b$10$seedhash17', 'US', 'user',  '2024-02-28 14:20:00-05:00'),
    (18, 'Sophia Johnson',    'sophia.johnson@example.com',   '$2b$10$seedhash18', 'US', 'user',  '2024-03-19 11:00:00-04:00'),
    (19, 'Liam Brown',        'liam.brown@example.com',       '$2b$10$seedhash19', 'US', 'user',  '2024-04-22 17:40:00-04:00'),
    (20, 'David Miller',      'david.miller@example.com',     '$2b$10$seedhash20', 'US', 'user',  '2024-06-05 09:15:00-04:00'),
    (21, 'Natalie Carter',    'natalie.carter@example.com',   '$2b$10$seedhash21', 'US', 'admin', '2024-01-05 08:00:00-05:00'),
    (22, 'Chris Evanson',     'chris.evanson@example.com',    '$2b$10$seedhash22', 'US', 'user',  '2025-01-12 12:30:00-05:00'),
    (23, 'Mia Hernandez',     'mia.hernandez@example.com',    '$2b$10$seedhash23', 'US', 'user',  '2025-04-14 20:00:00-04:00'),
    (24, 'Emma Watson-Hill',  'emma.wh@example.com',          '$2b$10$seedhash24', 'GB', 'user',  '2024-05-03 10:00:00+01:00'),
    (25, 'Zara Khan',         'zara.khan@example.com',        '$2b$10$seedhash25', 'GB', 'user',  '2024-07-08 08:45:00+01:00'),
    (26, 'Oliver Davis',      'oliver.davis@example.com',     '$2b$10$seedhash26', 'GB', 'user',  '2024-08-29 19:00:00+01:00'),
    (27, 'Emily Clark',       'emily.clark@example.com',      '$2b$10$seedhash27', 'GB', 'user',  '2025-02-02 15:10:00+00:00'),
    (28, 'Noah Wilson',       'noah.wilson@example.com',      '$2b$10$seedhash28', 'CA', 'user',  '2024-04-17 13:00:00-04:00'),
    (29, 'Leo Martin',        'leo.martin@example.com',       '$2b$10$seedhash29', 'CA', 'user',  '2024-09-25 18:45:00-04:00'),
    (30, 'Olivia Taylor',     'olivia.taylor@example.com',    '$2b$10$seedhash30', 'CA', 'user',  '2025-03-19 11:20:00-04:00'),
    (31, 'Hans Mueller',      'hans.mueller@example.com',     '$2b$10$seedhash31', 'DE', 'user',  '2024-06-11 10:00:00+02:00'),
    (32, 'Sarah Becker',      'sarah.becker@example.com',     '$2b$10$seedhash32', 'DE', 'user',  '2024-11-18 14:00:00+01:00'),
    (33, 'Lukas Weber',       'lukas.weber@example.com',      '$2b$10$seedhash33', 'DE', 'user',  '2025-05-05 16:30:00+02:00'),
    (34, 'Victor Hugo',       'victor.hugo@example.com',      '$2b$10$seedhash34', 'FR', 'user',  '2024-05-14 14:20:00+02:00'),
    (35, 'Emma Dubois',       'emma.dubois@example.com',      '$2b$10$seedhash35', 'FR', 'user',  '2024-10-01 09:00:00+02:00'),
    (36, 'Yuki Tanaka',       'yuki.tanaka@example.com',      '$2b$10$seedhash36', 'JP', 'user',  '2024-03-10 12:00:00+09:00'),
    (37, 'Kenji Sato',        'kenji.sato@example.com',       '$2b$10$seedhash37', 'JP', 'user',  '2024-07-15 16:30:00+09:00'),
    (38, 'Haruka Mori',       'haruka.mori@example.com',      '$2b$10$seedhash38', 'JP', 'user',  '2025-06-02 20:00:00+09:00'),
    (39, 'Lucas Silva',       'lucas.silva@example.com',      '$2b$10$seedhash39', 'BR', 'user',  '2025-04-10 11:30:00-03:00'),
    (40, 'Isabella Martinez', 'isabella.martinez@example.com','$2b$10$seedhash40', 'ES', 'user',  '2025-01-27 17:45:00+01:00');

-- ============================================================================
-- 10. PLAYLISTS & ORDERED PLAYLIST_SONGS (16 playlists, 1 intentionally empty)
-- ============================================================================

INSERT INTO playlists (playlist_id, playlist_name, visibility, created_at, user_id) VALUES
    (1,  'Bollywood Late Night',    'public',   '2025-01-12 22:00:00+05:30', 1),
    (2,  'Punjabi Gym Pump',        'public',   '2025-02-01 06:30:00+05:30', 2),
    (3,  'Morning Acoustic',        'public',   '2025-02-15 07:45:00+05:30', 3),
    (4,  'Work Focus Flow',         'private',  '2025-03-04 09:30:00+05:30', 6),
    (5,  'Global Pop Hits',         'public',   '2025-01-20 14:00:00-05:00', 16),
    (6,  'Midnight Synthwave',      'public',   '2025-03-10 23:15:00-05:00', 17),
    (7,  'Hip Hop Essentials',      'public',   '2025-04-02 18:00:00-04:00', 18),
    (8,  'Empty Draft Playlist',    'private',  '2025-05-01 12:00:00-04:00', 19),
    (9,  'British Indie & Rock',    'public',   '2025-02-20 16:20:00+00:00', 24),
    (10, 'Chill Sunday',            'unlisted', '2025-04-11 10:00:00+01:00', 25),
    (11, 'Cardio Dance Party',      'public',   '2025-03-22 08:00:00-04:00', 28),
    (12, 'German Metal & Rock',     'public',   '2025-02-28 20:10:00+01:00', 31),
    (13, 'French Electronic',       'public',   '2025-03-15 21:00:00+01:00', 34),
    (14, 'Tokyo Night Drive',       'public',   '2025-04-18 22:30:00+09:00', 36),
    (15, 'Late Night Jazz',         'public',   '2025-05-09 23:00:00+09:00', 37),
    (16, 'Cross-Border Favorites',  'public',   '2025-06-01 12:00:00+05:30', 9);

INSERT INTO playlist_songs (playlist_id, song_id, position) VALUES
    (1, 1, 1), (1, 4, 2), (1, 6, 3), (1, 7, 4), (1, 11, 5), (1, 2, 6), (1, 3, 7),
    (2, 9, 1), (2, 10, 2), (2, 13, 3), (2, 14, 4), (2, 15, 5), (2, 12, 6),
    (3, 27, 1), (3, 37, 2), (3, 39, 3), (3, 3, 4), (3, 11, 5),
    (4, 59, 1), (4, 60, 2), (4, 50, 3), (4, 51, 4), (4, 49, 5),
    (5, 16, 1), (5, 19, 2), (5, 21, 3), (5, 26, 4), (5, 34, 5), (5, 41, 6), (5, 58, 7),
    (6, 21, 1), (6, 22, 2), (6, 23, 3), (6, 50, 4), (6, 51, 5), (6, 48, 6),
    (7, 29, 1), (7, 42, 2), (7, 45, 3), (7, 46, 4), (7, 47, 5), (7, 64, 6),
    (9, 38, 1), (9, 40, 2), (9, 61, 3), (9, 62, 4), (9, 28, 5), (9, 36, 6),
    (10, 25, 1), (10, 37, 2), (10, 39, 3), (10, 49, 4), (10, 60, 5),
    (11, 17, 1), (11, 33, 2), (11, 34, 3), (11, 35, 4), (11, 43, 5), (11, 48, 6), (11, 58, 7),
    (12, 52, 1), (12, 53, 2), (12, 63, 3), (12, 54, 4), (12, 55, 5),
    (13, 24, 1), (13, 25, 2), (13, 48, 3), (13, 49, 4), (13, 50, 5), (13, 51, 6),
    (14, 54, 1), (14, 55, 2), (14, 56, 3), (14, 57, 4), (14, 58, 5), (14, 50, 6),
    (15, 59, 1), (15, 60, 2), (15, 23, 3), (15, 39, 4),
    (16, 4, 1), (16, 21, 2), (16, 34, 3), (16, 47, 4), (16, 56, 5), (16, 64, 6);

-- ============================================================================
-- 11. FOLLOWING & REVIEWS
-- ============================================================================

INSERT INTO following (user_id, artist_id) VALUES
    (1, 1), (1, 3), (1, 4), (1, 8),
    (2, 5), (2, 30), (2, 6), (2, 1),
    (3, 1), (3, 2), (3, 9), (3, 13),
    (4, 1), (4, 4), (4, 7),
    (5, 5), (5, 17), (5, 10),
    (6, 3), (6, 18), (6, 24), (6, 19),
    (7, 2), (7, 7), (7, 12),
    (8, 1), (8, 3), (8, 14),
    (9, 5), (9, 23), (9, 22), (9, 29),
    (10, 1), (10, 6), (10, 15),
    (16, 7), (16, 8), (16, 9), (16, 12),
    (17, 8), (17, 18), (17, 19),
    (18, 10), (18, 15), (18, 17), (18, 28),
    (19, 11), (19, 17), (19, 27),
    (20, 16), (20, 18), (20, 24),
    (22, 7), (22, 11), (22, 12),
    (23, 29), (23, 17), (23, 28),
    (24, 9), (24, 13), (24, 14), (24, 25),
    (25, 12), (25, 14), (25, 18),
    (26, 25), (26, 27), (26, 14),
    (28, 8), (28, 10), (28, 12), (28, 30),
    (29, 8), (29, 18), (29, 19),
    (31, 20), (31, 21), (31, 27),
    (32, 20), (32, 14), (32, 12),
    (34, 18), (34, 19), (34, 8),
    (35, 18), (35, 12), (35, 13),
    (36, 21), (36, 22), (36, 23),
    (37, 24), (37, 22), (37, 18),
    (39, 29), (39, 15), (39, 17),
    (40, 29), (40, 12), (40, 7);

INSERT INTO reviews (user_id, song_id, rating, comment, created_at) VALUES
    (1, 1,  5, 'Timeless melody, still hits hard.',             '2025-02-01 21:00:00+05:30'),
    (1, 4,  5, 'Best romantic track of recent years.',          '2025-03-12 22:10:00+05:30'),
    (1, 7,  5, 'Pure magic from A. R. Rahman.',                 '2025-04-04 20:00:00+05:30'),
    (2, 9,  5, 'Instant workout anthem.',                       '2025-02-10 07:00:00+05:30'),
    (2, 13, 4, 'Super catchy beat and vibe.',                   '2025-03-15 08:30:00+05:30'),
    (3, 1,  5, NULL,                                            '2025-04-02 10:00:00+05:30'), -- rating-only
    (3, 27, 4, 'Great wedding classic.',                        '2025-04-10 19:20:00+05:30'),
    (4, 11, 5, 'Lyrics hit every single time.',                 '2025-05-01 23:00:00+05:30'),
    (4, 15, 2, 'Overplayed at parties.',                        '2025-05-03 14:00:00+05:30'),
    (5, 13, 5, 'Played on repeat all week.',                    '2025-03-22 18:10:00+05:30'),
    (6, 59, 5, 'Peak modal jazz recording.',                    '2025-04-11 22:45:00+05:30'),
    (6, 50, 4, 'Night driving perfection.',                     '2025-04-18 23:10:00+05:30'),
    (7, 16, 4, 'Pop songwriting masterclass.',                  '2025-05-05 17:00:00+05:30'),
    (8, 6,  5, 'Emotional rock ballad.',                        '2025-05-12 21:30:00+05:30'),
    (9, 58, 4, 'Fun upbeat track.',                             '2025-06-01 11:15:00+05:30'),
    (10, 15, 3, 'Fun beat, simple lyrics.',                     '2025-06-10 16:00:00+05:30'),
    (16, 21, 5, 'Best synth-pop song of the decade.',           '2025-01-25 13:00:00-05:00'),
    (16, 19, 4, 'Relatable lyrics and crisp production.',       '2025-02-14 15:30:00-05:00'),
    (16, 34, 5, 'Never gets old.',                              '2025-03-08 18:00:00-05:00'),
    (17, 21, 5, 'Iconic 80s synth energy.',                     '2025-02-20 23:00:00-05:00'),
    (17, 50, 5, 'Essential Drive soundtrack track.',            '2025-03-19 23:45:00-04:00'),
    (17, 48, 4, 'Groovy guitars and synths.',                   '2025-04-03 19:00:00-04:00'),
    (18, 45, 5, 'Sharp lyricism and hard beat.',                '2025-04-12 17:15:00-04:00'),
    (18, 47, 5, 'Kendrick and SZA never miss.',                 '2025-04-20 18:30:00-04:00'),
    (18, 29, 3, 'Catchy hook, slightly repetitive.',            '2025-05-02 12:00:00-04:00'),
    (19, 31, 4, 'Minimalist production works so well.',         '2025-05-14 20:00:00-04:00'),
    (19, 63, 5, 'Classic nu-metal energy.',                     '2025-05-20 21:00:00-04:00'),
    (20, 43, 4, 'Pure feel-good funk.',                         '2025-06-05 14:30:00-04:00'),
    (22, 20, NULL, 'Interesting chill vibe, need more listens.','2025-06-11 22:00:00-04:00'), -- comment-only
    (24, 38, 5, 'Timeless Coldplay classic.',                   '2025-03-01 11:00:00+00:00'),
    (24, 61, 5, 'That riff is unforgettable.',                  '2025-03-18 19:00:00+00:00'),
    (25, 34, 4, 'Perfect party starter.',                       '2025-04-07 20:30:00+01:00'),
    (26, 62, 5, 'High-energy live favorite.',                   '2025-04-25 18:45:00+01:00'),
    (28, 24, 5, 'Dark atmospheric masterpiece.',                '2025-03-29 21:15:00-04:00'),
    (28, 25, 4, 'Smooth collab with Daft Punk.',                '2025-04-15 22:00:00-04:00'),
    (31, 52, 5, 'Absolute stadium banger.',                     '2025-03-05 19:00:00+01:00'),
    (31, 53, 4, 'Industrial classic.',                          '2025-04-09 20:00:00+01:00'),
    (34, 48, 5, 'French touch at its finest.',                  '2025-03-22 21:30:00+01:00'),
    (34, 49, 5, 'Heartbreaking and gorgeous.',                  '2025-04-18 22:10:00+02:00'),
    (36, 54, 5, 'Chaotic and ridiculously fun.',                '2025-04-21 19:00:00+09:00'),
    (36, 56, 5, 'Iconic anime opening.',                        '2025-05-03 20:15:00+09:00'),
    (37, 59, 5, 'Essential jazz album opener.',                 '2025-05-11 23:00:00+09:00'),
    (37, 60, 5, 'So peaceful late at night.',                   '2025-05-19 23:45:00+09:00'),
    (39, 64, 4, 'Summer energy all year.',                      '2025-05-24 16:00:00-03:00'),
    (40, 64, 5, 'Instant dancefloor hit.',                      '2025-06-08 22:00:00+02:00'),
    (40, 33, 2, 'Not my favorite style.',                       '2025-06-12 13:00:00+02:00');

-- ============================================================================
-- 12. PAYMENTS & SUBSCRIPTIONS (renewals, active, expired, canceled, failed)
-- ============================================================================

INSERT INTO payments (payment_id, user_id, plan_id, amount, currency, payment_mode, status, provider_ref, paid_at) VALUES
    -- India users (plans 1-4)
    (1,  1,  2,  119.00, 'INR', 'upi',         'succeeded', 'PAY-IN-0001', '2025-11-01 09:00:00+05:30'),
    (2,  1,  3, 1189.00, 'INR', 'upi',         'succeeded', 'PAY-IN-0002', '2026-06-01 09:00:00+05:30'), -- renewal to annual (active)
    (3,  2,  2,  119.00, 'INR', 'upi',         'succeeded', 'PAY-IN-0003', '2026-12-01 10:00:00+05:30'), -- active
    (4,  3,  1,    0.00, 'INR', 'free_tier',   'succeeded', 'PAY-IN-0004', '2026-01-01 00:00:00+05:30'), -- active free (ad-supported)
    (5,  4,  1,    0.00, 'INR', 'free_tier',   'succeeded', 'PAY-IN-0005', '2026-01-15 00:00:00+05:30'), -- active free
    (6,  5,  2,  119.00, 'INR', 'net_banking', 'succeeded', 'PAY-IN-0006', '2025-08-01 12:00:00+05:30'), -- expired
    (7,  6,  4,  179.00, 'INR', 'credit_card', 'succeeded', 'PAY-IN-0007', '2026-12-05 11:00:00+05:30'), -- active family
    (8,  7,  2,  119.00, 'INR', 'upi',         'failed',    'PAY-IN-0008', '2026-11-20 14:00:00+05:30'), -- failed payment
    (9,  8,  3, 1189.00, 'INR', 'credit_card', 'succeeded', 'PAY-IN-0009', '2026-03-01 08:30:00+05:30'), -- active
    (10, 9,  2,  119.00, 'INR', 'wallet',      'succeeded', 'PAY-IN-0010', '2026-12-02 18:00:00+05:30'), -- active
    (11, 10, 1,    0.00, 'INR', 'free_tier',   'succeeded', 'PAY-IN-0011', '2026-02-01 00:00:00+05:30'), -- active free
    (12, 11, 2,  119.00, 'INR', 'upi',         'refunded',  'PAY-IN-0012', '2026-05-10 15:00:00+05:30'), -- refunded -> canceled
    (13, 13, 2,  119.00, 'INR', 'debit_card',  'succeeded', 'PAY-IN-0013', '2026-12-10 12:00:00+05:30'), -- active
    (14, 14, 2,  119.00, 'INR', 'upi',         'pending',   'PAY-IN-0014', '2026-12-23 19:00:00+05:30'), -- pending
    -- US users (plans 5-8, 12)
    (15, 16, 7,   11.99, 'USD', 'credit_card', 'succeeded', 'PAY-US-0015', '2025-10-01 10:00:00-04:00'), -- expired
    (16, 16, 8,  119.00, 'USD', 'credit_card', 'succeeded', 'PAY-US-0016', '2026-04-01 10:00:00-04:00'), -- active annual
    (17, 17, 7,   11.99, 'USD', 'debit_card',  'succeeded', 'PAY-US-0017', '2026-12-01 14:00:00-05:00'), -- active
    (18, 18, 6,    4.99, 'USD', 'wallet',      'succeeded', 'PAY-US-0018', '2026-12-03 11:00:00-05:00'), -- active ad-lite
    (19, 19, 5,    0.00, 'USD', 'free_tier',   'succeeded', 'PAY-US-0019', '2026-01-10 00:00:00-05:00'), -- active free
    (20, 20, 7,   11.99, 'USD', 'credit_card', 'succeeded', 'PAY-US-0020', '2026-12-08 09:00:00-05:00'), -- active
    (21, 22, 12,   5.99, 'USD', 'wallet',      'succeeded', 'PAY-US-0021', '2025-07-01 12:00:00-04:00'), -- legacy plan expired
    (22, 23, 5,    0.00, 'USD', 'free_tier',   'succeeded', 'PAY-US-0022', '2026-03-01 00:00:00-05:00'), -- active free
    -- GB / CA / DE / FR / JP / BR / ES
    (23, 24, 9,   10.99, 'GBP', 'credit_card', 'succeeded', 'PAY-GB-0023', '2026-12-01 10:00:00+00:00'), -- active
    (24, 25, 9,   10.99, 'GBP', 'debit_card',  'succeeded', 'PAY-GB-0024', '2025-09-01 09:00:00+01:00'), -- expired
    (25, 28, 7,   11.99, 'USD', 'credit_card', 'succeeded', 'PAY-CA-0025', '2026-12-04 13:00:00-05:00'), -- active
    (26, 29, 8,  119.00, 'USD', 'credit_card', 'succeeded', 'PAY-CA-0026', '2026-02-01 18:00:00-05:00'), -- active
    (27, 31, 10,  10.99, 'EUR', 'credit_card', 'succeeded', 'PAY-DE-0027', '2026-12-01 10:00:00+01:00'), -- active
    (28, 34, 10,  10.99, 'EUR', 'debit_card',  'succeeded', 'PAY-FR-0028', '2026-12-05 14:00:00+01:00'), -- active
    (29, 36, 11, 980.00, 'JPY', 'credit_card', 'succeeded', 'PAY-JP-0029', '2026-12-01 12:00:00+09:00'), -- active
    (30, 37, 11, 980.00, 'JPY', 'wallet',      'succeeded', 'PAY-JP-0030', '2026-08-01 16:00:00+09:00'), -- expired
    (31, 40, 10,  10.99, 'EUR', 'credit_card', 'succeeded', 'PAY-ES-0031', '2026-12-02 17:00:00+01:00'); -- active

INSERT INTO subscriptions (subscription_id, user_id, plan_id, payment_id, start_date, end_date, status, auto_renew) VALUES
    (1,  1,  2,  1,  '2025-11-01', '2025-12-01', 'expired',  FALSE),
    (2,  1,  3,  2,  '2026-06-01', '2027-06-01', 'active',   TRUE),
    (3,  2,  2,  3,  '2026-12-01', '2027-01-01', 'active',   TRUE),
    (4,  3,  1,  4,  '2026-01-01', '2027-12-31', 'active',   FALSE), -- free ad-supported
    (5,  4,  1,  5,  '2026-01-15', '2027-12-31', 'active',   FALSE), -- free ad-supported
    (6,  5,  2,  6,  '2025-08-01', '2025-09-01', 'expired',  FALSE),
    (7,  6,  4,  7,  '2026-12-05', '2027-01-05', 'active',   TRUE),
    (8,  8,  3,  9,  '2026-03-01', '2027-03-01', 'active',   TRUE),
    (9,  9,  2,  10, '2026-12-02', '2027-01-02', 'active',   FALSE),
    (10, 10, 1,  11, '2026-02-01', '2027-12-31', 'active',   FALSE), -- free ad-supported
    (11, 11, 2,  12, '2026-05-10', '2026-06-10', 'canceled', FALSE),
    (12, 13, 2,  13, '2026-12-10', '2027-01-10', 'active',   TRUE),
    (13, 16, 7,  15, '2025-10-01', '2025-11-01', 'expired',  FALSE),
    (14, 16, 8,  16, '2026-04-01', '2027-04-01', 'active',   TRUE),
    (15, 17, 7,  17, '2026-12-01', '2027-01-01', 'active',   TRUE),
    (16, 18, 6,  18, '2026-12-03', '2027-01-03', 'active',   TRUE),  -- student ad-lite
    (17, 19, 5,  19, '2026-01-10', '2027-12-31', 'active',   FALSE), -- free ad-supported
    (18, 20, 7,  20, '2026-12-08', '2027-01-08', 'active',   TRUE),
    (19, 22, 12, 21, '2025-07-01', '2025-08-01', 'expired',  FALSE),
    (20, 23, 5,  22, '2026-03-01', '2027-12-31', 'active',   FALSE), -- free ad-supported
    (21, 24, 9,  23, '2026-12-01', '2027-01-01', 'active',   TRUE),
    (22, 25, 9,  24, '2025-09-01', '2025-10-01', 'expired',  FALSE),
    (23, 28, 7,  25, '2026-12-04', '2027-01-04', 'active',   TRUE),
    (24, 29, 8,  26, '2026-02-01', '2027-02-01', 'active',   TRUE),
    (25, 31, 10, 27, '2026-12-01', '2027-01-01', 'active',   TRUE),
    (26, 34, 10, 28, '2026-12-05', '2027-01-05', 'active',   TRUE),
    (27, 36, 11, 29, '2026-12-01', '2027-01-01', 'active',   TRUE),
    (28, 37, 11, 30, '2026-08-01', '2026-09-01', 'expired',  FALSE),
    (29, 40, 10, 31, '2026-12-02', '2027-01-02', 'active',   TRUE);

-- ============================================================================
-- 13. GUEST SESSIONS (25 sessions using native INET)
-- ============================================================================

INSERT INTO guest_sessions (session_id, ip_address, country_code, started_at, ended_at) VALUES
    (1,  '203.0.113.10',   'IN', '2026-11-01 08:00:00+05:30', '2026-11-01 08:35:00+05:30'),
    (2,  '203.0.113.11',   'IN', '2026-11-03 19:00:00+05:30', '2026-11-03 19:22:00+05:30'),
    (3,  '203.0.113.12',   'IN', '2026-11-08 22:15:00+05:30', '2026-11-08 23:05:00+05:30'),
    (4,  '203.0.113.13',   'IN', '2026-12-10 14:10:00+05:30', '2026-12-10 14:40:00+05:30'),
    (5,  '203.0.113.14',   'IN', '2026-12-20 09:00:00+05:30', NULL),
    (6,  '198.51.100.10',  'US', '2026-11-02 10:00:00-05:00', '2026-11-02 10:25:00-05:00'),
    (7,  '198.51.100.11',  'US', '2026-11-07 15:30:00-05:00', '2026-11-07 16:40:00-05:00'),
    (8,  '198.51.100.12',  'US', '2026-11-18 20:00:00-05:00', '2026-11-18 20:15:00-05:00'),
    (9,  '198.51.100.13',  'US', '2026-12-05 13:20:00-05:00', '2026-12-05 14:00:00-05:00'),
    (10, '198.51.100.14',  'US', '2026-12-22 18:00:00-05:00', NULL),
    (11, '192.0.2.10',     'GB', '2026-11-05 16:00:00+00:00', '2026-11-05 16:30:00+00:00'),
    (12, '192.0.2.11',     'GB', '2026-11-21 21:00:00+00:00', '2026-11-21 21:45:00+00:00'),
    (13, '192.0.2.12',     'GB', '2026-12-14 08:30:00+00:00', '2026-12-14 08:50:00+00:00'),
    (14, '198.51.100.21',  'CA', '2026-11-10 11:00:00-05:00', '2026-11-10 11:35:00-05:00'),
    (15, '198.51.100.22',  'CA', '2026-12-02 19:15:00-05:00', '2026-12-02 19:55:00-05:00'),
    (16, '192.0.2.30',     'DE', '2026-11-12 18:00:00+01:00', '2026-11-12 18:45:00+01:00'),
    (17, '192.0.2.31',     'DE', '2026-12-11 20:00:00+01:00', '2026-12-11 20:30:00+01:00'),
    (18, '192.0.2.40',     'FR', '2026-11-15 17:00:00+01:00', '2026-11-15 17:20:00+01:00'),
    (19, '192.0.2.41',     'FR', '2026-12-19 22:00:00+01:00', '2026-12-19 22:50:00+01:00'),
    (20, '203.0.113.50',   'JP', '2026-11-14 21:00:00+09:00', '2026-11-14 21:40:00+09:00'),
    (21, '203.0.113.51',   'JP', '2026-12-07 23:00:00+09:00', '2026-12-07 23:30:00+09:00'),
    (22, '203.0.113.52',   'JP', '2026-12-23 19:30:00+09:00', NULL),
    (23, '198.51.100.80',  'BR', '2026-11-28 15:00:00-03:00', '2026-11-28 15:40:00-03:00'),
    (24, '192.0.2.90',     'ES', '2026-12-09 20:00:00+01:00', '2026-12-09 20:25:00+01:00'),
    (25, '203.0.113.99',   'IN', '2026-12-23 21:00:00+05:30', NULL);

-- ============================================================================
-- 14. PLAYBACK EVENTS (1,200+ events: registered users + guests, skips & plays)
-- ============================================================================

-- 14a. Registered user playback across 6 months (2026-07 to 2026-12)
-- 960 deterministic rows spanning all 40 users, 64 songs, varying hours/completion
INSERT INTO playback_events (song_id, user_id, guest_session_id, played_at, listened_sec, completed)
SELECT
    s.song_id,
    u.user_id,
    NULL,
    TIMESTAMPTZ '2026-07-01 00:00:00+00'
        + ((n * 11) % 175) * INTERVAL '1 day'
        + ((n * 7) % 24)   * INTERVAL '1 hour'
        + ((n * 13) % 60)  * INTERVAL '1 minute',
    CASE
        WHEN (n % 5) = 0 THEN GREATEST(12, s.duration_sec / 6)   -- early skip (~20%)
        WHEN (n % 5) = 1 THEN GREATEST(45, s.duration_sec / 2)   -- partial listen (~20%)
        ELSE s.duration_sec                                      -- full play (~60%)
    END,
    (n % 5) >= 2
FROM generate_series(1, 960) AS n
JOIN users u ON u.user_id = ((n * 3) % 40) + 1
JOIN songs s ON s.song_id = ((n * 7 + u.user_id * 5) % 64) + 1;

-- 14b. High-affinity / viral repeats (top charts & repeat-listening queries)
INSERT INTO playback_events (song_id, user_id, guest_session_id, played_at, listened_sec, completed)
SELECT
    CASE (n % 6)
        WHEN 0 THEN 21  -- Blinding Lights
        WHEN 1 THEN 1   -- Tum Hi Ho
        WHEN 2 THEN 4   -- Kesariya
        WHEN 3 THEN 26  -- Shape of You
        WHEN 4 THEN 34  -- Levitating
        ELSE 45         -- HUMBLE.
    END AS song_id,
    ((n * 5) % 30) + 1 AS user_id,
    NULL,
    TIMESTAMPTZ '2026-12-01 08:00:00+00'
        + (n % 22) * INTERVAL '1 day'
        + (n % 14) * INTERVAL '1 hour',
    s.duration_sec,
    TRUE
FROM generate_series(1, 180) AS n
JOIN songs s ON s.song_id = CASE (n % 6)
    WHEN 0 THEN 21 WHEN 1 THEN 1 WHEN 2 THEN 4
    WHEN 3 THEN 26 WHEN 4 THEN 34 ELSE 45 END;

-- 14c. Guest session playbacks (including replays of the same song in a session!)
INSERT INTO playback_events (song_id, user_id, guest_session_id, played_at, listened_sec, completed)
SELECT
    s.song_id,
    NULL,
    gs.session_id,
    gs.started_at + ((n % 5) * INTERVAL '4 minutes'),
    CASE WHEN (n % 4) = 0 THEN 30 ELSE s.duration_sec END,
    (n % 4) <> 0
FROM generate_series(1, 120) AS n
JOIN guest_sessions gs ON gs.session_id = (n % 25) + 1
JOIN songs s ON s.song_id = CASE
    WHEN n % 10 = 0 THEN 21   -- intentional guest replay of Blinding Lights
    WHEN n % 10 = 1 THEN 1    -- intentional guest replay of Tum Hi Ho
    ELSE ((n * 11) % 64) + 1
END;

-- ============================================================================
-- 15. ADVERTISEMENTS, TARGETING & INJECTIONS
-- ============================================================================

INSERT INTO advertisements (ad_id, company_name, title, duration_sec, is_active) VALUES
    (1,  'Coca-Cola',         'Refresh Your Vibe',          15, TRUE),
    (2,  'Nike',              'Run The Rhythm',             30, TRUE),
    (3,  'Amazon',            'Prime Day Deals',            20, TRUE),
    (4,  'Samsung',           'Galaxy Buds Studio',         25, TRUE),
    (5,  'Sony',              'WH-1000XM5 Noise Cancel',    30, TRUE),
    (6,  'Bose',              'QuietComfort Immersive',     20, TRUE),
    (7,  'Netflix',           'Weekend Binge Drop',         30, TRUE),
    (8,  'Flipkart',          'Big Billion Beats',          15, TRUE),
    (9,  'Duolingo',          'Learn Languages Fast',       15, TRUE),
    (10, 'Apple',             'MacBook Air M-Series',       30, TRUE),
    (11, 'Adidas',            'Feel The Beat',              20, TRUE),
    (12, 'Zomato',            'Late Night Cravings',        15, FALSE);

INSERT INTO ad_targeting (ad_id, genre_id) VALUES
    (1, 1),  (1, 8),  (1, 9),
    (2, 3),  (2, 4),  (2, 17),
    (3, 1),  (3, 2),  (3, 14),
    (4, 1),  (4, 5),  (4, 10),
    (5, 6),  (5, 15), (5, 16),
    (6, 6),  (6, 7),  (6, 19),
    (7, 8),  (7, 10), (7, 11), (7, 20),
    (8, 8),  (8, 9),
    (9, 10), (9, 11), (9, 12),
    (10, 4), (10, 13),(10, 16),
    (11, 3), (11, 17),(11, 12),
    (12, 8), (12, 1);

-- Inject ads ONLY on guest sessions or users without an active ad-free plan
INSERT INTO ad_injections (playback_id, ad_id, offset_seconds, injected_at)
SELECT
    pe.playback_id,
    ((pe.playback_id % 11) + 1) AS ad_id,
    CASE WHEN (pe.playback_id % 3) = 0 THEN 0 ELSE 30 END AS offset_seconds,
    pe.played_at + CASE WHEN (pe.playback_id % 3) = 0 THEN INTERVAL '0 seconds' ELSE INTERVAL '30 seconds' END
FROM playback_events pe
LEFT JOIN user_effective_tier uet ON uet.user_id = pe.user_id
WHERE (pe.guest_session_id IS NOT NULL OR uet.effective_tier = 'free')
  AND (pe.playback_id % 3) = 0
LIMIT 150;

-- ============================================================================
-- 16. SEQUENCE SYNCHRONIZATION
-- ============================================================================

SELECT setval(pg_get_serial_sequence('streamdb.subscription_plans', 'plan_id'),         (SELECT MAX(plan_id)         FROM subscription_plans));
SELECT setval(pg_get_serial_sequence('streamdb.users',              'user_id'),         (SELECT MAX(user_id)         FROM users));
SELECT setval(pg_get_serial_sequence('streamdb.labels',             'label_id'),        (SELECT MAX(label_id)        FROM labels));
SELECT setval(pg_get_serial_sequence('streamdb.artists',            'artist_id'),       (SELECT MAX(artist_id)       FROM artists));
SELECT setval(pg_get_serial_sequence('streamdb.genres',             'genre_id'),        (SELECT MAX(genre_id)        FROM genres));
SELECT setval(pg_get_serial_sequence('streamdb.advertisements',     'ad_id'),           (SELECT MAX(ad_id)           FROM advertisements));
SELECT setval(pg_get_serial_sequence('streamdb.guest_sessions',     'session_id'),      (SELECT MAX(session_id)      FROM guest_sessions));
SELECT setval(pg_get_serial_sequence('streamdb.albums',             'album_id'),        (SELECT MAX(album_id)        FROM albums));
SELECT setval(pg_get_serial_sequence('streamdb.songs',              'song_id'),         (SELECT MAX(song_id)         FROM songs));
SELECT setval(pg_get_serial_sequence('streamdb.playlists',          'playlist_id'),     (SELECT MAX(playlist_id)     FROM playlists));
SELECT setval(pg_get_serial_sequence('streamdb.payments',           'payment_id'),      (SELECT MAX(payment_id)      FROM payments));
SELECT setval(pg_get_serial_sequence('streamdb.subscriptions',      'subscription_id'), (SELECT MAX(subscription_id) FROM subscriptions));
SELECT setval(pg_get_serial_sequence('streamdb.playback_events',    'playback_id'),     (SELECT MAX(playback_id)     FROM playback_events));
SELECT setval(pg_get_serial_sequence('streamdb.ad_injections',      'injection_id'),    (SELECT MAX(injection_id)    FROM ad_injections));

COMMIT;
