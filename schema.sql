-- schema.sql
-- Schema Design Assignment
--
-- Scenario chosen: [A. Music Streaming App]
--
-- Instructions:
--   1. Write \c to connect to your database.
--   2. Write DROP TABLE IF EXISTS statements in reverse dependency order.
--   3. Write CREATE TABLE statements in dependency order (parent tables first).
--      Use REFERENCES other_table(other_table_id) for every foreign key.
--      Use UNIQUE (col1, col2) on your association table's two foreign key columns.
--   4. Seed each table with at least 3 rows of realistic data.
--   5. Run: psql -f schema.sql  (Mac) or  sudo -u postgres psql -f schema.sql  (WSL)
--      Run it a second time to confirm it runs cleanly.

-- ============================================================
-- Step 1: Connect to your database
-- ============================================================

DROP DATABASE IF EXISTS music_db;
CREATE DATABASE music_db;
\c music_db

-- ============================================================
-- Step 2: Drop tables in reverse dependency order
-- (most dependent first, so foreign key constraints aren't violated)
-- ============================================================


DROP TABLE IF EXISTS playlist_song;
DROP TABLE IF EXISTS playlist;
DROP TABLE IF EXISTS song;
DROP TABLE IF EXISTS client;
DROP TABLE IF EXISTS artist;


-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================

CREATE TABLE artist (
    artist_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    bio TEXT
);
CREATE TABLE client (
    client_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE
);
CREATE TABLE song (
    song_id SERIAL PRIMARY KEY,
    artist_id INT NOT NULL REFERENCES artist(artist_id),
    title TEXT NOT NULL,
    genre TEXT,
    duration_seconds INT NOT NULL
);
CREATE TABLE playlist (
    playlist_id SERIAL PRIMARY KEY,
    created_by INT NOT NULL REFERENCES client(client_id),
    name TEXT NOT NULL,
    description TEXT
);
CREATE TABLE playlist_song (
    playlist_song_id SERIAL NOT NULL,
    playlist_id INT NOT NULL REFERENCES playlist(playlist_id),
    song_id INT NOT NULL REFERENCES song(song_id),
    UNIQUE (playlist_id, song_id)
);

-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================



-- ARTISTS

INSERT INTO artist (name, bio) VALUES
  ('Nova Skies',       'A dreamy indie pop duo from Portland.'),
  ('DJ Renzo',         'Berlin-based producer blending techno and soul.'),
  ('The Hollow Pines', 'Storytelling folk rock from Nashville.');

-- USERS

INSERT INTO client (username, email) VALUES
  ('aurora_m',     'aurora@example.com'),
  ('jakethesound', 'jake@example.com'),
  ('lena.waves',   'lena@example.com');

-- SONGS

INSERT INTO song (artist_id, title, genre, duration_seconds) VALUES
  (1, 'Violet Hour',        'Indie Pop',  213),
  (2, 'Submerge',           'Electronic', 368),
  (3, 'River Road',         'Folk Rock',  278);

-- PLAYLISTS

INSERT INTO playlist (created_by, name, description) VALUES
  (1, 'Morning Glow',    'Soft tracks to ease into the day.'),
  (2, 'Festival Ready',  'High-energy tracks for peak hours.'),
  (3, 'Folk & Feelings', 'Acoustic storytelling at its best.');

-- PLAYLIST_SONGS

INSERT INTO playlist_song (playlist_id, song_id) VALUES
  (1, 1),
  (2, 2),
  (3, 3);