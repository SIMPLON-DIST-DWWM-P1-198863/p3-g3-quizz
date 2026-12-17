import { Route, Routes } from "react-router";
import TestPageQuiz from "./pages/TestPageQuiz";
import Articles from "./pages/Articles";
import ArticlePage from "./pages/ArticlePage";
import CreateArticlePage from "./pages/CreateArticlePage";
import EditArticlePage from "./pages/EditArticlePage";

function App() {
  return (
    <Routes>
      <Route path="/" element={<TestPageQuiz />} />
      <Route path="/articles" element={<Articles />} />
      <Route path="/articles/:rawId" element={<ArticlePage />} />
      <Route path="/createArticle" element={<CreateArticlePage />} />
      <Route path="/editArticle/:rawId" element={<EditArticlePage />} />
    </Routes>
  );
}

export default App;
