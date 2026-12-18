import { Link, Route, Routes } from "react-router";
import Articles from "./pages/Articles";
import ArticlePage from "./pages/ArticlePage";
import CreateArticlePage from "./pages/CreateArticlePage";
import EditArticlePage from "./pages/EditArticlePage";

function App() {
  return (
    <>
      <header>
        <nav>
          <ul>
            <li>
              <Link to="/">Articles</Link>
            </li>
            <li>
              <Link to="/createArticle">Créer un article</Link>
            </li>
          </ul>
        </nav>
      </header>
      <Routes>
        <Route path="/" element={<Articles />} />
        <Route path="/articles/:rawId" element={<ArticlePage />} />
        <Route path="/createArticle" element={<CreateArticlePage />} />
        <Route path="/editArticle/:rawId" element={<EditArticlePage />} />
      </Routes>
    </>
  );
}

export default App;
