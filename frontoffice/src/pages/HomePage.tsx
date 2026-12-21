import { useEffect, useState } from "react";
import { Link } from "react-router";
import QuizCard from "../components/QuizCard";
import "./HomePage.css";

type Quiz = {
  id: number;
  title: string;
  img_url: string;
};

function HomePage() {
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
    <main className="homepage">
      <h2>Quiz disponibles :</h2>
      <ul className="quizzes">
        {quizzes.map((quiz) => (
          <li key={quiz.id}>
            <QuizCard quiz={quiz} />
          </li>
        ))}
      </ul>
      <p>
        <Link to="/createQuiz">Créer son propre quiz</Link>
      </p>
      <p>
        <Link to="/articles">Voir les articles</Link>
      </p>
    </main>
  );
}

export default HomePage;
