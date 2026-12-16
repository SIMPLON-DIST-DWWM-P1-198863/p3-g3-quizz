import express from "express";
import { config } from "dotenv";
import cors from "cors";
import { Pool } from "pg";

config();
const { API_PORT, DB_HOST, DB_PORT, DB_USER, DB_PASSWORD, DB_DATABASE } =
  process.env;
const PORT = API_PORT;
const app = express();
app.use(cors());

const db = new Pool({
  host: DB_HOST,
  port: Number(DB_PORT),
  user: DB_USER,
  password: DB_PASSWORD,
  database: DB_DATABASE,
});

app.get("/", async (req, res) => {
  const { rows } = await db.query("SELECT 1+1;");
  res.json(rows);
});

app.get("/quizs", async (req, res) => {
  const { rows } = await db.query("SELECT id, title, img_url FROM quiz");
  res.json(rows);
});

app.get("/questionss", async (req, res) => {
  const { rows } = await db.query(
    "SELECT id, quiz_id, question, option_1, option_2, option_3, option_4, correct_option FROM questions",
  );
  res.json(rows);
});

app.get("/levels", async (req, res) => {
  const { rows } = await db.query("SELECT id, name, min_score FROM level");
  res.json(rows);
});

app.get("/scores", async (req, res) => {
  const { rows } = await db.query("SELECT id, player_name, score FROM score");
  res.json(rows);
});

app.get("/articles", async (req, res) => {
  const { rows } = await db.query(
    "SELECT id, title, update_date, content FROM article",
  );
  res.json(rows);
});

app.listen(PORT, () => {
  console.log(`API available on http://localhost:${PORT} !`);
});
