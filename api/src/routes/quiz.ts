import { Router } from "express";
import { db } from "../lib/database.js";

export const quizRouter = Router();

quizRouter.get("/", async (req, res) => {
  const { rows } = await db.query("SELECT id, title, img_url FROM quiz");
  res.json(rows);
});

quizRouter.post("/", async (req, res) => {
  const { rows } = await db.query(
    `INSERT INTO quiz (title, img_url) VALUES ($1, $2)`,
    [req.body.title, req.body.img_url],
  );

  res.json(rows);
});
