import { Route, Routes } from "react-router";
import HomePage from "./pages/HomePage";
import Articles from "./pages/Articles";
import ArticlePage from "./pages/ArticlePage";
import CreateQuizPage from "./pages/CreateQuizPage";
import CreateQuestionPage from "./pages/CreateQuestionPage";

function App() {
  return (
    <>
      <Routes>
        <Route path="/" element={<HomePage />} />
        <Route path="/articles" element={<Articles />} />
        <Route path="/articles/:rawId" element={<ArticlePage />} />
        <Route path="/createQuiz" element={<CreateQuizPage />} />
        <Route path="/createQuestion" element={<CreateQuestionPage />} />
      </Routes>
    </>
  );
}

export default App;
