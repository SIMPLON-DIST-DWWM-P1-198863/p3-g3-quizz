import { Route, Routes } from "react-router";
import CreateQuizPage from "./pages/CreateQuizPage";

function App() {
  return (
    <>
      <Routes>
        <Route path="/createQuiz" element={<CreateQuizPage />} />
      </Routes>
    </>
  );
}

export default App;
