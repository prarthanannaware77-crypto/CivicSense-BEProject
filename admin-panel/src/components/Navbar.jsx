
import { Search, Bell } from "lucide-react";

export default function Navbar() {
  return (
    <header className="navbar">
      <div className="nav-heading">
        <h2>Administration</h2>
        <p>Monitor and manage civic services</p>
      </div>

      <div className="nav-actions">
        <div className="search-box">
          <Search size={17} />
          <input
            type="text"
            placeholder="Search..."
          />
        </div>

        <button className="notification-btn">
          <Bell size={20} />
          <span className="notification-dot"></span>
        </button>

        <div className="nav-avatar">AD</div>
      </div>
    </header>
  );
}
