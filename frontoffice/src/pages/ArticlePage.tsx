import { useEffect, useState } from "react";
import { useParams } from "react-router";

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

  useEffect(() => {
    async function fetchData() {
      const rawData = await fetch(`http://localhost:5193/articles/${id}`);
      const data = await rawData.json();
      setArticle(data);
    }
    fetchData();
  }, []);

  if (!article) return <p>Loading...</p>;

  return (
    <>
      <h1>{article.title}</h1>
      <p>{article.content}</p>
    </>
  );
}
