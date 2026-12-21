import { Router } from "express";
import { db } from "../lib/database.js";

export const questionsRouter = Router();

questionsRouter.get("/", async (req, res) => {
  const { rows } = await db.query(
    "SELECT id, quiz_id, question, option_1, option_2, option_3, option_4, correct_option FROM questions",
  );
  res.json(rows);
});

questionsRouter.post("/", async (req, res) => {
  const {
    quiz_id,
    question,
    option_1,
    option_2,
    option_3,
    option_4,
    correct_option,
  } = req.body;
  const { rows } = await db.query(
    `INSERT INTO quiz (quiz_id, question, option_1, option_2, option_3, option_4, correct_option) VALUES ($1, $2, $3, $4, $5, $6, $7)`,
    [quiz_id, question, option_1, option_2, option_3, option_4, correct_option],
  );

  res.json(rows);
});
