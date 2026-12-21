import { Router } from "express";
import { db } from "../lib/database.js";

export const articleRouter = Router();

articleRouter.get("/", async (req, res) => {
  const { rows } = await db.query(
    "SELECT id, title, update_date, content FROM article",
  );
  res.json(rows);
});

articleRouter.get("/:rawId", async (req, res) => {
  const { rawId } = req.params;
  const id = Number(rawId);
  const { rows } = await db.query(
    "SELECT id, title, update_date, content FROM article WHERE id=$1",
    [id],
  );
  res.json(rows[0]);
});

articleRouter.delete("/:rawId", async (req, res) => {
  const { rawId } = req.params;
  const id = Number(rawId);
  const { rows } = await db.query("DELETE FROM article WHERE id=$1", [id]);
  res.json(rows[0]);
});

articleRouter.post("/", async (req, res) => {
  const { title, content } = req.body;
  const { rows } = await db.query(
    "INSERT INTO article (title, content) VALUES ($1, $2)",
    [title, content],
  );
  res.status(201).json(rows);
});

articleRouter.put("/:rawId", async (req, res) => {
  const { rawId } = req.params;
  const id = Number(rawId);
  const { title, content } = req.body;
  const { rows } = await db.query(
    "UPDATE article SET title=$1, content=$2, update_date=NOW() WHERE id=$3",
    [title, content, id],
  );
  res.json(rows[0]);
});
