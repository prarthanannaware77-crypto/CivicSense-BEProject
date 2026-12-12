
import {
  ClipboardList,
  Clock3,
  LoaderCircle,
  CircleCheck,
  MapPin
} from "lucide-react";

import {
  AreaChart,
  Area,
  XAxis,
  YAxis,
  CartesianGrid,
  Tooltip,
  ResponsiveContainer
} from "recharts";

import StatCard from "../components/StatCard";

const chartData = [
  { day: "Mon", complaints: 24 },
  { day: "Tue", complaints: 38 },
  { day: "Wed", complaints: 30 },
  { day: "Thu", complaints: 52 },
  { day: "Fri", complaints: 42 },
  { day: "Sat", complaints: 65 },
  { day: "Sun", complaints: 48 }
];

const recentComplaints = [
  {
    id: "CS-1001",
    title: "Garbage accumulation",
    category: "Sanitation",
    location: "Kothrud, Pune",
    status: "Pending"
  },
  {
    id: "CS-1002",
    title: "Road pothole",
    category: "Roads",
    location: "Baner, Pune",
    status: "In Progress"
  },
  {
    id: "CS-1003",
    title: "Water leakage",
    category: "Water Supply",
    location: "Wakad, Pune",
    status: "Resolved"
  },
  {
    id: "CS-1004",
    title: "Streetlight failure",
    category: "Electricity",
    location: "Hadapsar, Pune",
    status: "Pending"
  }
];

export default function Dashboard() {
  return (
    <div className="dashboard">

      <div className="welcome-section">
        <div>
          <h1>Dashboard Overview</h1>
          <p>Monitor and manage civic complaints across the city.</p>
        </div>

        <div className="location-label">
          <MapPin size={16} />
          Pune, Maharashtra
        </div>
      </div>

      <div className="stats-grid">

        <StatCard
          title="Total Complaints"
          value="1,248"
          icon={ClipboardList}
          color="blue"
          description="Total reports received"
        />

        <StatCard
          title="Pending"
          value="284"
          icon={Clock3}
          color="orange"
          description="Awaiting attention"
        />

        <StatCard
          title="In Progress"
          value="196"
          icon={LoaderCircle}
          color="purple"
          description="Currently being addressed"
        />

        <StatCard
          title="Resolved"
          value="768"
          icon={CircleCheck}
          color="green"
          description="Successfully completed"
        />

      </div>

      <div className="dashboard-grid">

        <section className="panel">
          <h3>Complaint Activity</h3>
          <p className="panel-subtitle">
            Weekly complaint submission overview
          </p>

          <div className="chart-area">
            <ResponsiveContainer width="100%" height="100%">
              <AreaChart data={chartData}>
                <defs>
                  <linearGradient id="chartColor" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="0%" stopColor="#3478E5" stopOpacity={0.3} />
                    <stop offset="100%" stopColor="#3478E5" stopOpacity={0} />
                  </linearGradient>
                </defs>

                <CartesianGrid
                  strokeDasharray="3 3"
                  vertical={false}
                />

                <XAxis dataKey="day" />
                <YAxis />
                <Tooltip />

                <Area
                  type="monotone"
                  dataKey="complaints"
                  stroke="#3478E5"
                  strokeWidth={3}
                  fill="url(#chartColor)"
                />
              </AreaChart>
            </ResponsiveContainer>
          </div>
        </section>

        <section className="panel">
          <h3>Resolution Summary</h3>
          <p className="panel-subtitle">
            Overall complaint progress
          </p>

          <h1 className="resolution-number">61.5%</h1>

          <div className="progress-track">
            <div className="progress-fill"></div>
          </div>

          <p className="resolution-info">
            768 resolved out of 1,248 complaints
          </p>
        </section>

      </div>

      <section className="panel complaints-panel">
        <h3>Recent Complaints</h3>
        <p className="panel-subtitle">
          Latest reports submitted by citizens
        </p>

        <div className="table-wrapper">
          <table>
            <thead>
              <tr>
                <th>COMPLAINT ID</th>
                <th>ISSUE</th>
                <th>LOCATION</th>
                <th>STATUS</th>
              </tr>
            </thead>

            <tbody>
              {recentComplaints.map((item) => (
                <tr key={item.id}>
                  <td>{item.id}</td>
                  <td>
                    <strong>{item.title}</strong>
                    <small>{item.category}</small>
                  </td>
                  <td>{item.location}</td>
                  <td>
                    <span className={`status ${item.status.toLowerCase().replace(" ", "-")}`}>
                      {item.status}
                    </span>
                  </td>
                </tr>
              ))}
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
