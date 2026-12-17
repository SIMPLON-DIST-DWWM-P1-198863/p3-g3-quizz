import type { SubmitEvent } from "react";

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
  };

  return (
    <>
      <h1>Créer un nouveau quiz</h1>
      <form onSubmit={hSubmit}>
        <label>
          Title
          <input type="text" name="name" />
        </label>
        <label>
          Image
          <input type="url" name="image" />
        </label>
        <button type="submit">Enregistrer</button>
      </form>
    </>
  );
}
