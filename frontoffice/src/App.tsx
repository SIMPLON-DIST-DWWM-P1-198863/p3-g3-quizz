import { Route, Routes } from "react-router";
import CreateQuizPage from "./pages/CreateQuizPage";
import CreateQuestionPage from "./pages/CreateQuestionPage";

function App() {
  return (
    <>
      <Routes>
        <Route path="/createQuiz" element={<CreateQuizPage />} />
        <Route path="/createQuestion" element={<CreateQuestionPage />} />
      </Routes>
    </>
  );
}

export default App;
