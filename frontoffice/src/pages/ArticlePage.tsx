import { useEffect, useState } from "react";
import { Link, useNavigate, useParams } from "react-router";

type Article = {
  id: number;
  title: string;
  createdAt: string;
  content: string;
};

export default function ArticlePage() {
  const [article, setArticle] = useState<Article | null>(null);
  const { rawId } = useParams();
  const id = Number(rawId);
  const navigate = useNavigate();

  useEffect(() => {
    async function fetchData() {
      const rawData = await fetch(`http://localhost:5193/articles/${id}`);
      const data = await rawData.json();
      setArticle(data);
    }
    fetchData();
  }, []);

  const hDeleteArticle = async () => {
    if (confirm("Êtes-vous sûr de vouloir supprimer cet article ?")) {
      await fetch(`http://localhost:5193/articles/${id}`, {
        method: "DELETE",
      });
      navigate("/articles");
    }
  };

  if (!article) return <p>Loading...</p>;

  return (
    <>
      <h1>
        {article.title} <button onClick={hDeleteArticle}>X</button>{" "}
        <Link to={`/editArticle/${id}`}>Modifier</Link>
      </h1>
      <p>{article.content}</p>
    </>
  );
}
