import express from "express";
import { config } from "dotenv";
import cors from "cors";
import { quizRouter } from "./routes/quiz.js";
import { questionsRouter } from "./routes/questions.js";
import { levelRouter } from "./routes/level.js";
import { scoreRouter } from "./routes/score.js";
import { articleRouter } from "./routes/article.js";
import { db } from "./lib/database.js";

config();
const { API_PORT } = process.env;
const PORT = API_PORT;
const app = express();
app.use(cors());
app.use(express.json());

app.use("/quizs", quizRouter);
app.use("/questionss", questionsRouter);
app.use("/levels", levelRouter);
app.use("/scores", scoreRouter);
app.use("/articles", articleRouter);

app.listen(PORT, () => {
  console.log(`API available on http://localhost:${PORT} !`);
});
