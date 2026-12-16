import { Router } from "express";
import { db } from "../lib/database.js";

export const quizRouter = Router();

quizRouter.get("/", async (req, res) => {
  const { rows } = await db.query("SELECT id, title, img_url FROM quiz");
  res.json(rows);
});
