import { useEffect, useState } from "react";
import { Link } from "react-router";
import "./Articles.css";

type Article = {
  id: number;
  title: string;
  createdAt: string;
  content: string;
};

function Articles() {
  const [articles, setArticles] = useState<Article[]>([]);

  useEffect(() => {
    async function fetchData() {
      const rawData = await fetch("http://localhost:5193/articles");
      const cleanData = (await rawData.json()) as Article[];

      setArticles(cleanData);
    }

    fetchData();
  }, []);

  return (
    <div className="articles">
      <h1>Articles</h1>
      <ul>
        {articles.map((article) => (
          <li key={article.id}>
            <Link to={`/articles/${article.id}`}>{article.title}</Link>
          </li>
        ))}
      </ul>
    </div>
  );
}

export default Articles;
