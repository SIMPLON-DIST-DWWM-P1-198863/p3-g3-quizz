import { Route, Routes } from "react-router";
import TestPageQuiz from "./pages/TestPageQuiz";

function App() {
  return (
    <Routes>
      <Route path="/" element={<TestPageQuiz />} />
    </Routes>
  );
}

export default App;
