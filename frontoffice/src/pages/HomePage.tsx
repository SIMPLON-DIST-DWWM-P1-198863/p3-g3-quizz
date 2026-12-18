import { useEffect, useState } from "react";
import "./HomePage.css";

type Quiz = {
  id: number;
  title: string;
  img_url: string;
};

function HomePage() {
  const [quiz, setQuiz] = useState<Quiz[]>([]);

  useEffect(() => {
    fetch("http://localhost:3310/quiz")
      .then((res) => res.json())
      .then((data) => {
        console.log(data);
        setQuiz(data);
      })
      .catch((err) => console.log(err));
  }, []);

  return (
    <main className="home">
      <h2>Quiz disponibles :</h2>

      <div className="liste-quiz">
        {quiz.map((q) => (
          <a href={"/quiz/" + q.id} className="carte" key={q.id}>
            <div className="carte-img">Quizzcard</div>
            <p>{q.title}</p>
          </a>
        ))}
      </div>

      {/* TODO mettre les bons liens quand le router sera fait */}
      <a href="/classement" className="lien">Afficher le classement</a>
      <a href="/creer" className="lien">Créer son propre quiz</a>
    </main>
  );
}

export default HomePage;
