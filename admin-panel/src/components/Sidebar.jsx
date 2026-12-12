import { NavLink } from "react-router-dom";
import {
  LayoutDashboard,
  ClipboardList,
  Users,
  ChartNoAxesCombined,
  MapPin
} from "lucide-react";

const menuItems = [
  { name: "Dashboard", path: "/", icon: LayoutDashboard },
  { name: "Complaints", path: "/complaints", icon: ClipboardList },
  { name: "Users", path: "/users", icon: Users },
  { name: "Analytics", path: "/analytics", icon: ChartNoAxesCombined },
];

export default function Sidebar() {
  return (
    <aside className="sidebar">
      <div className="brand">
        <div className="brand-icon">
          <MapPin size={23} />
        </div>
        <div>
          <h2>CivicSense</h2>
          <span>SMART CIVIC MANAGEMENT</span>
        </div>
      </div>

      <p className="menu-label">MAIN MENU</p>

      <nav className="nav-menu">
        {menuItems.map((item) => {
          const Icon = item.icon;

          return (
            <NavLink
              key={item.path}
              to={item.path}
              end={item.path === "/"}
              className={({ isActive }) =>
                `nav-link ${isActive ? "active" : ""}`
              }
            >
              <Icon size={19} />
              <span>{item.name}</span>
            </NavLink>
          );
        })}
      </nav>

      <div className="sidebar-bottom">
        <div className="admin-profile">
          <div className="avatar">AD</div>
          <div>
            <strong>Administrator</strong>
            <span>System Admin</span>
          </div>
        </div>
        <p className="sidebar-footer">
          CivicSense © 2026
        </p>
      </div>
    </aside>
  );
}
