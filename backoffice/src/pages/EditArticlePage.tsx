import { useEffect, useState, type SubmitEvent } from "react";
import { useNavigate, useParams } from "react-router";

type Article = {
  id: number;
  title: string;
  createdAt: string;
  content: string;
};

function EditArticlePage() {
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

  const hSubmit = async (evt: SubmitEvent<HTMLFormElement>) => {
    evt.preventDefault();
    const formData = new FormData(evt.target);
    const data = Object.fromEntries(formData);

    await fetch(`http://localhost:5193/articles/${id}`, {
      method: "PUT",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(data),
    });
    navigate(`/articles/${id}`);
  };

  if (!article) return <p>Loading...</p>;

  return (
    <div>
      <h1>Modifier l'article n°{id}</h1>
      <form onSubmit={hSubmit}>
        <label>
          Titre de l'article
          <input type="text" name="title" defaultValue={article.title} />
        </label>
        <label>
          Contenu
          <textarea name="content" defaultValue={article.content}></textarea>
        </label>
        <button type="submit">Enregistrer</button>
      </form>
    </div>
  );
}

export default EditArticlePage;
