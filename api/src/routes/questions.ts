import { Router } from "express";
import { db } from "../lib/database.js";

export const questionsRouter = Router();

questionsRouter.get("/", async (req, res) => {
  const { rows } = await db.query(
    "SELECT id, quiz_id, question, option_1, option_2, option_3, option_4, correct_option FROM questions",
  );
  res.json(rows);
});
