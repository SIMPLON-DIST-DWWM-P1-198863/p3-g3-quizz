import type { SubmitEvent } from "react";
import { useNavigate } from "react-router";

function CreateArticlePage() {
  const navigate = useNavigate();

  const hSubmit = async (evt: SubmitEvent<HTMLFormElement>) => {
    evt.preventDefault();
    const formData = new FormData(evt.target);
    const data = Object.fromEntries(formData);

    await fetch("http://localhost:5193/articles", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(data),
    });
    navigate("/articles");
  };

  return (
    <div>
      <h1>Créer un nouvel article</h1>
      <form onSubmit={hSubmit}>
        <label>
          Titre de l'article
          <input type="text" name="title" />
        </label>
        <label>
          Contenu
          <textarea name="content"></textarea>
        </label>
        <button type="submit">Publier l'article</button>
      </form>
    </div>
  );
}

export default CreateArticlePage;
