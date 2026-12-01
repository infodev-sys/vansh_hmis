"use client";
import { useState, useEffect } from "react";
import Link from "next/link";
import {
  ArrowUpRight,
  Activity,
  Layers,
  ClipboardList,
  ShieldCheck,
  ChevronRight,
  Plus,
  X,
  Pill,
  FlaskConical,
  ScanLine,
  FileHeart,
  BriefcaseBusiness,
  Warehouse,
  Wallet,
  Siren,
} from "lucide-react";
import { advancedGroups, workflowOnly } from "../lib/phase2-policy.js";
import { actions } from "../lib/phase2-ui.js";
import { title, slug, can } from "../lib/modules.js";
import "./department.css";
const areaIcons = {
  pharmacy: Pill,
  laboratory: FlaskConical,
  radiology: ScanLine,
  emr: FileHeart,
  hr: BriefcaseBusiness,
  inventory: Warehouse,
  accounts: Wallet,
  emergency: Siren,
};
export default function Department({ area, group, user }) {
  const AreaIcon = areaIcons[area] || Layers;
  const models = advancedGroups[group].filter((m) => can(user, m));
  const [counts, setCounts] = useState({}),
    [selected, setSelected] = useState(null),
    [values, setValues] = useState({}),
    [busy, setBusy] = useState(false),
    [error, setError] = useState(""),
    [notice, setNotice] = useState(""),
    [refresh, setRefresh] = useState(0);
  useEffect(() => {
    let active = true;
    Promise.all(
      models.map(async (m) => {
        try {
          const r = await fetch(`/api/${slug(m)}?limit=1`, {
            cache: "no-store",
          });
          const j = await r.json();
          return [m, r.ok ? j.total : null];
        } catch {
          return [m, null];
        }
      }),
    ).then((rows) => {
      if (active) setCounts(Object.fromEntries(rows));
    });
    return () => {
      active = false;
    };
  }, [area, user, refresh]);
  const available = (actions[area] || []).filter(
    (a) =>
      can(user, a[2], true) &&
      (!a[4] || user.roles.includes(a[4])) &&
      (!(area === "emr") ||
        user.roles.some((r) => ["DOCTOR", "EMERGENCY_DOCTOR"].includes(r))) &&
      (!(["laboratory", "radiology"].includes(area) && a[0] === "order") ||
        user.roles.some((r) =>
          ["DOCTOR", "HOSPITAL_ADMIN", "BRANCH_ADMIN"].includes(r),
        ) ||
        user.super) &&
      (!(["laboratory", "radiology"].includes(area) && a[0] === "bill") ||
        !user.roles.includes("DOCTOR") ||
        user.roles.includes("HOSPITAL_ADMIN")),
  );
  async function submit(e) {
    e.preventDefault();
    setBusy(true);
    setError("");
    try {
      const body = {};
      for (const f of selected[3]) {
        const v = values[f.name];
        if (f.type === "checkbox") {
          body[f.name] = !!v;
          continue;
        }
        if (v === undefined || v === "") continue;
        body[f.name] =
          f.type === "number"
            ? Number(v)
            : f.type === "datetime-local"
              ? new Date(v).toISOString()
              : v;
      }
      const r = await fetch(`/api/phase2/${area}/${selected[0]}`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(body),
      });
      const j = await r.json();
      if (!r.ok) throw Error(j.error || "Request failed");
      setNotice(
        `Action completed. Record #${j.id}${j.invoiceId ? " · Invoice #" + j.invoiceId : ""}`,
      );
      setSelected(null);
      setRefresh((v) => v + 1);
    } catch (e) {
      setError(e.message);
    } finally {
      setBusy(false);
    }
  }
  return (
    <div className="department-workspace" data-area={area}>
      <div className="department-hero">
        <div>
          <span className="dept-kicker">
            <Activity size={15} /> DEPARTMENT WORKSPACE
          </span>
          <h1>{group}</h1>
          <p>
            Manage records and authorized workflows in one connected workspace.
          </p>
          <span className="dept-secure">
            <ShieldCheck size={15} /> Hospital-scoped access
          </span>
        </div>
        <div className="dept-hero-art">
          <AreaIcon size={76} strokeWidth={1.3} />
        </div>
      </div>
      {notice && (
        <p role="status" className="notice">
          {notice}
        </p>
      )}
      <div className="dept-section-title">
        <h2>Live department overview</h2>
        <span className="muted">Database records</span>
      </div>
      <div className="dept-metrics">
        {models.slice(0, 4).map((m) => (
          <Link
            className="panel dept-stat"
            key={m}
            href={`/dashboard/${slug(m)}`}
          >
            <span className="dept-icon">
              <ClipboardList size={20} />
            </span>
            <ArrowUpRight className="dept-arrow" size={18} />
            <span className="muted">{title(m)}</span>
            <strong>
              {counts[m] === undefined
                ? "…"
                : counts[m] === null
                  ? "—"
                  : counts[m].toLocaleString("en-IN")}
            </strong>
          </Link>
        ))}
      </div>
      {available.length > 0 && (
        <>
          <div className="dept-section-title">
            <h2>Department actions</h2>
            <span className="muted">Transactional workflows</span>
          </div>
          <div className="dept-actions">
            {available.map((a) => (
              <button
                key={a[0]}
                className="panel dept-action"
                onClick={() => {
                  setSelected(a);
                  setValues({});
                  setError("");
                }}
              >
                <span className="dept-icon">
                  <Plus size={20} />
                </span>
                <b>{a[1]}</b>
                <ChevronRight size={18} />
              </button>
            ))}
          </div>
        </>
      )}
      <div className="dept-section-title">
        <h2>Records & directories</h2>
        <span className="muted">Search, filter and export</span>
      </div>
      <div className="dept-directory">
        {models.map((m) => (
          <Link
            className="panel dept-record"
            key={m}
            href={`/dashboard/${slug(m)}`}
          >
            <span className="dept-icon">
              <ClipboardList size={18} />
            </span>
            <div>
              <b>{title(m)}</b>
              <small>
                {workflowOnly.includes(m)
                  ? "Workflow-managed records"
                  : "Record directory"}
              </small>
            </div>
            <span>{counts[m] ?? "—"}</span>
            <ChevronRight size={17} />
          </Link>
        ))}
      </div>
      {selected && (
        <div className="modal-backdrop">
          <section className="modal" role="dialog" aria-modal="true">
            <div className="modal-head">
              <div>
                <span className="eyebrow">DEPARTMENT ACTION</span>
                <h2>{selected[1]}</h2>
              </div>
              <button
                className="icon-btn"
                aria-label="Close"
                onClick={() => setSelected(null)}
              >
                <X />
              </button>
            </div>
            <form className="form" onSubmit={submit}>
              {selected[3].map((f) => (
                <label key={f.name}>
                  {f.label}
                  {f.type === "textarea" ? (
                    <textarea
                      required={!f.optional}
                      value={values[f.name] || ""}
                      onChange={(e) =>
                        setValues({ ...values, [f.name]: e.target.value })
                      }
                    />
                  ) : f.type === "direction" ? (
                    <select
                      required
                      value={values[f.name] || ""}
                      onChange={(e) =>
                        setValues({ ...values, [f.name]: e.target.value })
                      }
                    >
                      <option value="">Choose</option>
                      <option>IN</option>
                      <option>OUT</option>
                    </select>
                  ) : f.type === "checkbox" ? (
                    <input
                      type="checkbox"
                      checked={!!values[f.name]}
                      onChange={(e) =>
                        setValues({ ...values, [f.name]: e.target.checked })
                      }
                    />
                  ) : (
                    <input
                      required={!f.optional}
                      type={f.type === "decimal" ? "number" : f.type}
                      min={
                        ["number", "decimal"].includes(f.type)
                          ? f.type === "decimal"
                            ? 0
                            : 1
                          : undefined
                      }
                      step={f.type === "decimal" ? "0.01" : undefined}
                      value={values[f.name] || ""}
                      onChange={(e) =>
                        setValues({ ...values, [f.name]: e.target.value })
                      }
                    />
                  )}
                </label>
              ))}
              {error && (
                <p className="error" role="alert">
                  {error}
                </p>
              )}
              <button className="btn" disabled={busy}>
                {busy ? "Submitting…" : "Confirm action"}
              </button>
            </form>
          </section>
        </div>
      )}
    </div>
  );
}
