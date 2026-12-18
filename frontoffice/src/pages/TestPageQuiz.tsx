import { useEffect, useState } from "react";
import { Link } from "react-router";
import QuizCard from "../components/QuizCard";
import "./TestPageQuiz.css";

type Quiz = {
  id: number;
  title: string;
  img_url: string;
};

function TestPageQuiz() {
  const [quizzes, setQuizzes] = useState<Quiz[]>([]);

  useEffect(() => {
    async function fetchData() {
      const rawData = await fetch("http://localhost:5193/quizs");
      const cleanData = (await rawData.json()) as Quiz[];

      setQuizzes(cleanData);
    }

    fetchData();
  }, []);

  return (
    <>
      <p>
        <Link to="/articles">Voir les articles</Link>
      </p>
      <ul className="quizzes">
        {quizzes.map((quiz) => (
          <li key={quiz.id}>
            <QuizCard quiz={quiz} />
          </li>
        ))}
      </ul>
    </>
  );
}

export default TestPageQuiz;
