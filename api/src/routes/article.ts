import { Router } from "express";
import { db } from "../lib/database.js";

export const articleRouter = Router();

articleRouter.get("/", async (req, res) => {
  const { rows } = await db.query(
    "SELECT id, title, update_date, content FROM article",
  );
  res.json(rows);
});
