-- bdd du projet quizz

DROP TABLE IF EXISTS scores;
DROP TABLE IF EXISTS questions;
DROP TABLE IF EXISTS levels;
DROP TABLE IF EXISTS quiz;
DROP TABLE IF EXISTS articles;

CREATE TABLE quiz (
  id SERIAL PRIMARY KEY,
  title VARCHAR(100) NOT NULL,
  img_url VARCHAR(255)
);

CREATE TABLE levels (
  id SERIAL PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  min_score INT
);

CREATE TABLE questions (
  id SERIAL PRIMARY KEY,
  question TEXT NOT NULL,
  option_1 VARCHAR(255),
  option_2 VARCHAR(255),
  option_3 VARCHAR(255),
  option_4 VARCHAR(255),
  correct_option INT,
  quiz_id INT REFERENCES quiz(id),
  level_id INT REFERENCES levels(id)
);

CREATE TABLE scores (
  id SERIAL PRIMARY KEY,
  player_name VARCHAR(50),
  score INT,
  quiz_id INT REFERENCES quiz(id),
  level_id INT REFERENCES levels(id)
);

CREATE TABLE articles (
  id SERIAL PRIMARY KEY,
  title VARCHAR(150),
  update_date DATE,
  content TEXT
);
