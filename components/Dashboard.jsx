"use client";
import Link from "next/link";
import { useEffect, useState } from "react";
import {
  Users,
  Stethoscope,
  CalendarDays,
  BedDouble,
  IndianRupee,
  Activity,
  ArrowUpRight,
  RefreshCw,
  Plus,
  ChevronRight,
  Building2,
  Clock,
  ShieldCheck,
  Receipt,
  HeartPulse,
  ArrowRight,
} from "lucide-react";
import {
  ResponsiveContainer,
  AreaChart,
  Area,
  XAxis,
  YAxis,
  Tooltip,
  CartesianGrid,
} from "recharts";
import { can, slug } from "../lib/modules.js";
const number = (n, money = false) =>
  (money ? "₹" : "") +
  Number(n).toLocaleString("en-IN", { maximumFractionDigits: 2 });
const dateLabel = (d) =>
  new Date(d + "T00:00:00").toLocaleDateString("en-IN", {
    day: "numeric",
    month: "short",
  });
const primary = [
  ["patients", "Total patients", Users, "teal", "Patient directory", "Patient"],
  [
    "appointments",
    "Appointments today",
    CalendarDays,
    "blue",
    "Scheduled visits",
    "Appointment",
  ],
  [
    "opd",
    "OPD visits today",
    Stethoscope,
    "violet",
    "Outpatient care",
    "OPDVisit",
  ],
  [
    "todayRevenue",
    "Collections today",
    IndianRupee,
    "amber",
    "Recorded payments",
    "Payment",
  ],
];
const secondary = [
  ["ipd", "Active admissions", Activity, "blue"],
  ["doctors", "Doctors", Stethoscope, "violet"],
  ["monthlyRevenue", "Monthly collections", IndianRupee, "teal"],
  ["pending", "Outstanding dues", Receipt, "amber"],
];
const moneyKeys = ["todayRevenue", "monthlyRevenue", "pending"];
const quick = [
  ["Patient", "Patient records", Users],
  ["Appointment", "Appointments", CalendarDays],
  ["OPDVisit", "OPD workspace", Stethoscope],
  ["IPDAdmission", "IPD workspace", BedDouble],
  ["Invoice", "Billing", Receipt],
  ["Hospital", "Hospital profile", Building2],
];
function Metric({ item, data }) {
  const [key, label, Icon, tone, caption, model] = item;
  return (
    <article className={`metric panel metric-${tone}`}>
      <div className="metric-top">
        <span className={`metric-icon ${tone}`}>
          <Icon size={21} />
        </span>
        {model && (
          <Link
            className="metric-link"
            href={`/dashboard/${slug(model)}`}
            aria-label={`Open ${label}`}
          >
            <ArrowUpRight size={18} />
          </Link>
        )}
      </div>
      <div className="metric-body">
        <span className="metric-label">{label}</span>
        <strong>{number(data[key], moneyKeys.includes(key))}</strong>
      </div>
      <div className="metric-bottom">
        <span className="metric-caption">
          {caption || "Current database snapshot"}
        </span>
        <span className="metric-mark" aria-hidden="true" />
      </div>
    </article>
  );
}
export default function Dashboard({ user }) {
  const [data, setData] = useState(null),
    [error, setError] = useState(""),
    [branch, setBranch] = useState(""),
    [branches, setBranches] = useState([]),
    [refresh, setRefresh] = useState(0),
    [loading, setLoading] = useState(true);
  useEffect(() => {
    if (!user.branchId && can(user, "Branch"))
      fetch("/api/branches?limit=100")
        .then((r) => r.json())
        .then((j) => setBranches(j.rows || []))
        .catch(() => {});
  }, [user.branchId, user.permissions]);
  useEffect(() => {
    const controller = new AbortController();
    setLoading(true);
    setData(null);
    setError("");
    fetch("/api/dashboard?branchId=" + encodeURIComponent(branch), {
      signal: controller.signal,
    })
      .then(async (r) => {
        const j = await r.json();
        if (!r.ok) throw Error(j.error || "Unable to load dashboard");
        setData(j);
      })
      .catch((e) => {
        if (e.name !== "AbortError") setError(e.message);
      })
      .finally(() => {
        if (!controller.signal.aborted) setLoading(false);
      });
    return () => controller.abort();
  }, [branch, refresh]);
  const occupancy =
    data && data.beds != null && data.occupied != null
      ? data.beds
        ? Math.min(100, Math.round((data.occupied / data.beds) * 100))
        : 0
      : null;
  const firstName = user.name.split(" ")[0];
  const trendTotal = data?.trend?.reduce(
    (sum, day) => sum + Number(day.patients || 0),
    0,
  );
  const heroStats = data
    ? [
        ["appointments", "Appointments today", CalendarDays, "Appointment"],
        ["ipd", "Active admissions", BedDouble, "IPDAdmission"],
        ["pending", "Outstanding dues", Receipt, "Invoice"],
      ]
        .filter(([k, , , m]) => data[k] != null && can(user, m))
        .slice(0, 2)
    : [];
  const top = data
    ? primary.filter(([k, , , , , m]) => data[k] != null && can(user, m))
    : [];
  const other = data ? secondary.filter(([k]) => data[k] != null) : [];
  return (
    <>
      <div className="page-heading dashboard-heading">
        <div>
          <span className="eyebrow">
            <span className="status-dot" /> HOSPITAL OVERVIEW
          </span>
          <h1>
            Dashboard<span className="heading-period">.</span>
          </h1>
          <p className="muted">
            A single view of your hospital operations and care delivery.
          </p>
        </div>
        <div className="dashboard-actions">
          {!user.branchId && branches.length > 0 && (
            <label className="branch-select">
              <Building2 size={17} />
              <select
                aria-label="Filter by branch"
                value={branch}
                onChange={(e) => setBranch(e.target.value)}
              >
                <option value="">All permitted branches</option>
                {branches.map((b) => (
                  <option key={b.id} value={b.id}>
                    {b.name}
                  </option>
                ))}
              </select>
            </label>
          )}
          <button
            className="btn secondary"
            onClick={() => setRefresh((v) => v + 1)}
            disabled={loading}
          >
            <RefreshCw size={16} /> Refresh
          </button>
        </div>
      </div>
      <section className="welcome-banner">
        <div className="welcome-content">
          <span className="welcome-kicker">
            <HeartPulse size={16} /> CONNECTED CARE / YOUR WORKSPACE
          </span>
          <h2>{`Welcome back, ${firstName}.`}</h2>
          <p>
            Manage patient care, appointments and daily operations in one
            workspace.
          </p>
          <div className="welcome-actions">
            {can(user, "Patient", true) && (
              <Link className="btn welcome-btn" href="/dashboard/patient">
                <Plus size={17} /> Manage patients
              </Link>
            )}
            {can(user, "Appointment") && (
              <Link className="banner-link" href="/dashboard/appointment">
                Appointments <ArrowRight size={16} />
              </Link>
            )}
          </div>
        </div>
        <div className="welcome-snapshot">
          <div className="welcome-date">
            <Clock size={15} />
            {new Date().toLocaleDateString("en-IN", {
              weekday: "long",
              day: "numeric",
              month: "long",
            })}
          </div>
          <span className="snapshot-heading">
            <Activity size={15} /> TODAY AT A GLANCE
          </span>
          {heroStats.length ? (
            heroStats.map(([key, label, Icon]) => (
              <div className="snapshot-row" key={key}>
                <span className="snapshot-icon">
                  <Icon size={18} />
                </span>
                <span>{label}</span>
                <strong>{number(data[key], moneyKeys.includes(key))}</strong>
              </div>
            ))
          ) : (
            <div className="snapshot-fallback">
              <ShieldCheck size={27} />
              <span>
                {loading
                  ? "Loading workspace snapshot…"
                  : "Your role-scoped workspace"}
              </span>
            </div>
          )}
        </div>
      </section>
      {error && (
        <div className="error" role="alert">
          {error}{" "}
          <button className="link-btn" onClick={() => setRefresh((v) => v + 1)}>
            Try again
          </button>
        </div>
      )}
      {loading ? (
        <div className="metrics">
          {Array.from({ length: 4 }, (_, i) => (
            <div key={i} className="skeleton metric-skeleton" />
          ))}
        </div>
      ) : (
        data && (
          <>
            <div className="section-heading">
              <h2>Performance overview</h2>
              <span className="live-label">
                <span className="status-dot" /> Live database snapshot
              </span>
            </div>
            <div className="metrics">
              {top.map((item) => (
                <Metric item={item} data={data} key={item[0]} />
              ))}
              {!top.length && (
                <p className="muted">
                  No permitted indicators for this account.
                </p>
              )}
            </div>
            <div className="dashboard-grid premium-charts">
              <section className="panel chart-panel">
                <div className="panel-heading">
                  <div>
                    <h2>Patient registrations</h2>
                    <p className="muted">
                      Registration activity over the last 7 days
                    </p>
                  </div>
                  <span className="subtle-tag">Last 7 days</span>
                </div>
                {data.trend.length ? (
                  <>
                    <div className="chart-summary">
                      <strong>{number(trendTotal)}</strong>
                      <span>
                        <span className="status-dot" /> Registrations in this
                        period
                      </span>
                    </div>
                    <div className="chart-container">
                      <ResponsiveContainer width="100%" height="100%">
                        <AreaChart
                          data={data.trend}
                          margin={{ left: -20, right: 12, top: 12, bottom: 0 }}
                        >
                          <defs>
                            <linearGradient
                              id="patientFill"
                              x1="0"
                              y1="0"
                              x2="0"
                              y2="1"
                            >
                              <stop
                                offset="0%"
                                stopColor="#0d9488"
                                stopOpacity={0.24}
                              />
                              <stop
                                offset="100%"
                                stopColor="#0d9488"
                                stopOpacity={0.015}
                              />
                            </linearGradient>
                          </defs>
                          <CartesianGrid
                            stroke="var(--line)"
                            strokeDasharray="4 5"
                            vertical={false}
                          />
                          <XAxis
                            dataKey="date"
                            tickFormatter={dateLabel}
                            tick={{ fontSize: 11, fill: "var(--muted)" }}
                            axisLine={false}
                            tickLine={false}
                          />
                          <YAxis
                            allowDecimals={false}
                            tick={{ fontSize: 11, fill: "var(--muted)" }}
                            axisLine={false}
                            tickLine={false}
                          />
                          <Tooltip
                            labelFormatter={dateLabel}
                            contentStyle={{
                              background: "var(--panel)",
                              border: "1px solid var(--line)",
                              borderRadius: 12,
                              color: "var(--ink)",
                            }}
                          />
                          <Area
                            type="monotone"
                            dataKey="patients"
                            name="Patients"
                            stroke="#0d9488"
                            fill="url(#patientFill)"
                            strokeWidth={3}
                            activeDot={{
                              r: 5,
                              strokeWidth: 2,
                              stroke: "var(--panel)",
                            }}
                          />
                        </AreaChart>
                      </ResponsiveContainer>
                    </div>
                  </>
                ) : (
                  <div className="empty">No permitted registration data.</div>
                )}
              </section>
              <section className="panel occupancy-panel">
                <div className="panel-heading">
                  <div>
                    <h2>Bed occupancy</h2>
                    <p className="muted">Current inpatient capacity</p>
                  </div>
                  <span className="metric-icon teal">
                    <BedDouble size={20} />
                  </span>
                </div>
                {occupancy !== null ? (
                  <>
                    <div
                      className="occupancy-ring"
                      style={{ "--progress": `${occupancy}%` }}
                    >
                      <div>
                        <strong>{occupancy}%</strong>
                        <span>Occupied</span>
                      </div>
                    </div>
                    <div className="capacity-label">
                      <span>Capacity</span>
                      <strong>{number(data.beds)} beds</strong>
                    </div>
                    <div
                      className="capacity-track"
                      role="img"
                      aria-label={`${occupancy}% occupied`}
                    >
                      <span style={{ width: `${occupancy}%` }} />
                    </div>
                    <div className="occupancy-legend">
                      <div>
                        <i className="legend-dot occupied" />
                        <span>Occupied</span>
                        <b>{data.occupied}</b>
                      </div>
                      <div>
                        <i className="legend-dot available" />
                        <span>Available</span>
                        <b>{Math.max(0, data.beds - data.occupied)}</b>
                      </div>
                    </div>
                    {can(user, "Bed") && (
                      <Link className="panel-link" href="/dashboard/bed">
                        View bed directory <ChevronRight size={16} />
                      </Link>
                    )}
                  </>
                ) : (
                  <div className="empty">
                    Capacity data unavailable for this role.
                  </div>
                )}
              </section>
            </div>
            {other.length > 0 && (
              <>
                <div className="section-heading">
                  <h2>Operational snapshot</h2>
                </div>
                <div className="metrics">
                  {other.map((item) => (
                    <Metric key={item[0]} item={item} data={data} />
                  ))}
                </div>
              </>
            )}
            <div className="dashboard-grid recent-grid">
              <section className="panel">
                <div className="panel-heading">
                  <div>
                    <h2>Recent registrations</h2>
                    <p className="muted">Latest patient records</p>
                  </div>
                  {can(user, "Patient") && (
                    <Link className="panel-link" href="/dashboard/patient">
                      View all <ChevronRight size={16} />
                    </Link>
                  )}
                </div>
                {data.recent.length ? (
                  <div className="recent-list">
                    {data.recent.map((p) => (
                      <Link
                        href={`/dashboard/patients/${p.id}`}
                        className="recent"
                        key={p.id}
                      >
                        <span className="avatar">{p.name[0]}</span>
                        <div className="recent-person">
                          <b>{p.name}</b>
                          <small>{p.uhid}</small>
                        </div>
                        <span className="recent-date">
                          {new Date(p.createdAt).toLocaleDateString("en-IN", {
                            day: "numeric",
                            month: "short",
                          })}
                        </span>
                      </Link>
                    ))}
                  </div>
                ) : (
                  <div className="empty">No permitted records.</div>
                )}
              </section>
              <section className="panel">
                <div className="panel-heading">
                  <div>
                    <h2>Workspace shortcuts</h2>
                    <p className="muted">Open your most-used modules</p>
                  </div>
                </div>
                <div className="quick-grid">
                  {quick
                    .filter(([m]) => can(user, m))
                    .map(([m, label, Icon]) => (
                      <Link key={m} href={`/dashboard/${slug(m)}`}>
                        <span className="metric-icon teal">
                          <Icon size={20} />
                        </span>
                        <strong>{label}</strong>
                        <ArrowUpRight size={15} />
                      </Link>
                    ))}
                </div>
              </section>
            </div>
          </>
        )
      )}
      <div className="dashboard-footer">
        <ShieldCheck size={15} /> Role-scoped workspace{" "}
        <span>Vansh HMIS · Enterprise workspace</span>
      </div>
    </>
  );
}
