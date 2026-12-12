import Complaints from "./pages/Complaints";

import { Routes, Route } from "react-router-dom";

import Sidebar from "./components/Sidebar";
import Navbar from "./components/Navbar";
import Dashboard from "./pages/Dashboard";

// Temporary pages for modules we will build later
function ComingSoon({ title }) {
  return (
    <div className="dashboard">
      <h1>{title}</h1>
      <p>This module is under development.</p>
    </div>
  );
}

export default function App() {
  return (
    <div className="app-layout">
      {/* Left sidebar */}
      <Sidebar />

      {/* Main content area */}
      <main className="main-content">
        <Navbar />

        {/* Page navigation */}
        <Routes>
          <Route path="/" element={<Dashboard />} />

         <Route path="/complaints" element={<Complaints />} />

          <Route
            path="/users"
            element={<ComingSoon title="Users" />}
          />

          <Route
            path="/analytics"
            element={<ComingSoon title="Analytics" />}
          />
        </Routes>
      </main>
    </div>
  );
}
