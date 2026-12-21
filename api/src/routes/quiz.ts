import { Router } from "express";
import { db } from "../lib/database.js";

export const quizRouter = Router();

quizRouter.get("/", async (req, res) => {
  const { rows } = await db.query("SELECT id, title, img_url FROM quiz");
  res.json(rows);
});

quizRouter.post("/", async (req, res) => {
  const { title, img_url } = req.body;
  const { rows } = await db.query(
    `INSERT INTO quiz (title, img_url) VALUES ($1, $2)`,
    [title, img_url],
  );

  res.json(rows);
});
