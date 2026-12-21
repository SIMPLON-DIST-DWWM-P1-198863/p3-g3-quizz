import "./QuizCard.css";

type QuizCardProps = {
  quiz: {
    id: number;
    title: string;
    img_url: string;
  };
};

function QuizCard({ quiz }: QuizCardProps) {
  return (
    <figure className="quiz-card">
      <img src={quiz.img_url} alt={quiz.title} />
      <figcaption>{quiz.title}</figcaption>
    </figure>
  );
}

export default QuizCard;
