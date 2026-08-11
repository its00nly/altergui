import { Navigate, Route, Routes } from "react-router-dom";
import DocsLayout from "./DocsLayout";
import DocsHome from "./DocsHome";
import DocsPage from "./DocsPage";
import DocsTools from "./DocsTools";
import DocsExplore from "./DocsExplore";

export default function DocsApp() {
  return (
    <Routes>
      <Route element={<DocsLayout />}>
        <Route index element={<DocsHome />} />
        <Route path="explore" element={<DocsExplore />} />
        <Route path="tools" element={<DocsTools />} />
        <Route path=":slug" element={<DocsPage />} />
        <Route path="*" element={<Navigate to="/docs" replace />} />
      </Route>
    </Routes>
  );
}
