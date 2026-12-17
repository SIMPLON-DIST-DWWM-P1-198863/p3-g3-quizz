import { Router } from "express";
import { db } from "../lib/database.js";

export const scoreRouter = Router();

scoreRouter.get("/", async (req, res) => {
  const { rows } = await db.query("SELECT id, player_name, score FROM score");
  res.json(rows);
});
