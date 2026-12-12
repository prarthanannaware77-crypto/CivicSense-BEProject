
import { useState } from "react";
import { Search, Filter, MapPin } from "lucide-react";

const complaintsData = [
  {
    id: "CS-1001",
    title: "Garbage accumulation",
    category: "Sanitation",
    location: "Kothrud, Pune",
    date: "12 Dec 2026",
    status: "Pending",
  },
  {
    id: "CS-1002",
    title: "Road pothole",
    category: "Roads",
    location: "Baner, Pune",
    date: "11 Dec 2026",
    status: "In Progress",
  },
  {
    id: "CS-1003",
    title: "Water leakage",
    category: "Water Supply",
    location: "Wakad, Pune",
    date: "10 Dec 2026",
    status: "Resolved",
  },
  {
    id: "CS-1004",
    title: "Streetlight failure",
    category: "Electricity",
    location: "Hadapsar, Pune",
    date: "09 Dec 2026",
    status: "Pending",
  },
];

export default function Complaints() {
  const [search, setSearch] = useState("");
  const [statusFilter, setStatusFilter] = useState("All");

  const filteredComplaints = complaintsData.filter((complaint) => {
    const matchesSearch =
      complaint.title.toLowerCase().includes(search.toLowerCase()) ||
      complaint.id.toLowerCase().includes(search.toLowerCase());

    const matchesStatus =
      statusFilter === "All" || complaint.status === statusFilter;

    return matchesSearch && matchesStatus;
  });

  return (
    <div className="dashboard">
      <div className="welcome-section">
        <div>
          <h1>Complaints Management</h1>
          <p>View, search and manage citizen complaints.</p>
        </div>
      </div>

      <section className="panel complaints-panel">
        <div className="complaint-toolbar">
          <div className="complaint-search">
            <Search size={18} />
            <input
              type="text"
              placeholder="Search by complaint ID or issue..."
              value={search}
              onChange={(e) => setSearch(e.target.value)}
            />
          </div>

          <div className="complaint-filter">
            <Filter size={17} />
            <select
              value={statusFilter}
              onChange={(e) => setStatusFilter(e.target.value)}
            >
              <option value="All">All Status</option>
              <option value="Pending">Pending</option>
              <option value="In Progress">In Progress</option>
              <option value="Resolved">Resolved</option>
            </select>
          </div>
        </div>

        <div className="table-wrapper">
          <table>
            <thead>
              <tr>
                <th>COMPLAINT ID</th>
                <th>ISSUE</th>
                <th>LOCATION</th>
                <th>DATE</th>
                <th>STATUS</th>
              </tr>
            </thead>

            <tbody>
              {filteredComplaints.map((complaint) => (
                <tr key={complaint.id}>
                  <td>{complaint.id}</td>
                  <td>
                    <strong>{complaint.title}</strong>
                    <small>{complaint.category}</small>
                  </td>
                  <td>
                    <MapPin size={14} />
                    {" "}{complaint.location}
                  </td>
                  <td>{complaint.date}</td>
                  <td>
                    <span
                      className={`status ${complaint.status
                        .toLowerCase()
                        .replace(" ", "-")}`}
                    >
                      {complaint.status}
                    </span>
                  </td>
                </tr>
              ))}

              {filteredComplaints.length === 0 && (
                <tr>
                  <td colSpan="5">No complaints found.</td>
                </tr>
              )}
            </tbody>
          </table>
        </div>

        <p className="demo-note">
          Sample data for development purposes.
        </p>
      </section>
    </div>
  );
}
