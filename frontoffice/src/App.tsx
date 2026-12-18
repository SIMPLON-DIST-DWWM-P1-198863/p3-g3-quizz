import { Route, Routes } from "react-router";
import TestPageQuiz from "./pages/TestPageQuiz";
import Articles from "./pages/Articles";
import ArticlePage from "./pages/ArticlePage";

function App() {
  return (
    <Routes>
      <Route path="/" element={<TestPageQuiz />} />
      <Route path="/articles" element={<Articles />} />
      <Route path="/articles/:rawId" element={<ArticlePage />} />
    </Routes>
  );
}

export default App;
