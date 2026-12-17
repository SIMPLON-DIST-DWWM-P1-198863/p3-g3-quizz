import { Router } from "express";
import { db } from "../lib/database.js";

export const levelRouter = Router();

levelRouter.get("/", async (req, res) => {
  const { rows } = await db.query("SELECT id, name, min_score FROM level");
  res.json(rows);
});
