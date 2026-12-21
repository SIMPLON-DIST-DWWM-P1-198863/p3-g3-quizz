import type { SubmitEvent } from "react";
import { toast } from "react-toastify";

export default function CreateQuestionPage() {
  const hSubmit = (evt: SubmitEvent<HTMLFormElement>) => {
    evt.preventDefault();
    const formData = new FormData(evt.target);
    const data = Object.fromEntries(formData);

    fetch("http://localhost:5193/questionss", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(data),
    });
    toast("Question créée avec succès !");
  };

  return (
    <>
      <h1>Créer une nouvelle question</h1>
      <form onSubmit={hSubmit}>
        <label>
          Catégorie du quiz
          <select name="category" id="quiz_id">
            <option value="">Choisir une catégorie</option>
            <option value="animaux">Animaux</option>
            <option value="sport">Sport</option>
            <option value="cuisine">Cuisine</option>
            <option value="voyages">Voyages</option>
            <option value="manga">Manga</option>
            <option value="musique">Musique</option>
          </select>
        </label>
        <label>
          Intitulé
          <input type="text" name="question" />
        </label>
        <label>
          Réponse 1
          <input type="text" name="option_1" />
        </label>
        <label>
          Réponse 2
          <input type="text" name="option_2" />
        </label>
        <label>
          Réponse 3
          <input type="text" name="option_3" />
        </label>
        <label>
          Réponse 4
          <input type="text" name="option_4" />
        </label>
        <label>
          Réponse correcte
          <input type="text" name="correct_option" />
        </label>
        <button type="submit">Enregistrer</button>
      </form>
    </>
  );
}
