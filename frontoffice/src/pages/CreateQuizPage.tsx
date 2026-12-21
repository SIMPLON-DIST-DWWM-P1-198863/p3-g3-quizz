import type { SubmitEvent } from "react";
import { toast } from "react-toastify";

export default function CreateQuizPage() {
  const hSubmit = (evt: SubmitEvent<HTMLFormElement>) => {
    evt.preventDefault();
    const formData = new FormData(evt.target);
    const data = Object.fromEntries(formData);

    fetch("http://localhost:5193/quizs", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(data),
    });
    toast("Quiz créé avec succès !");
  };

  return (
    <>
      <h1>Créer un nouveau quiz</h1>
      <form onSubmit={hSubmit}>
        <label>
          Title
          <input type="text" name="title" />
        </label>
        <label>
          Image
          <input type="url" name="img_url" />
        </label>
        <button type="submit">Enregistrer</button>
      </form>
    </>
  );
}
