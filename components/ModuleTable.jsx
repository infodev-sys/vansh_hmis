"use client";
import { workflowOnly } from "../lib/phase2-policy.js";
import "./module-table.css";
import { useState, useEffect, useCallback } from "react";
import {
  Plus,
  Search,
  Download,
  RefreshCw,
  Printer,
  X,
  Pencil,
  ClipboardList,
  ArrowLeft,
  ArrowRight,
  Filter,
  Database,
  Layers,
  ShieldCheck,
  Eye,
} from "lucide-react";
import { schema } from "../lib/schema-meta.js";
import { title, slug, can, immutable, special } from "../lib/modules.js";
const auto = [
  "uhid",
  "visitNo",
  "admissionNo",
  "invoiceNo",
  "token",
  "passwordHash",
  "sessionVersion",
  "authorId",
  "administeredById",
  "total",
  "paid",
  "dischargedAt",
];
const aliases = { IPDAdmission: "ipd", OPDVisit: "opd", Invoice: "billing" };
const pathFor = (m) => aliases[m] || slug(m);
const display = (v) =>
  v == null
    ? "—"
    : typeof v === "boolean"
      ? v
        ? "Yes"
        : "No"
      : String(v).length > 90
        ? String(v).slice(0, 90) + "…"
        : String(v);
function Cell({ name, value }) {
  if (value == null) return <span className="muted">—</span>;
  if (typeof value === "boolean" || name === "status") {
    const label =
      typeof value === "boolean"
        ? value
          ? "Yes"
          : "No"
        : String(value).replaceAll("_", " ");
    const tone =
      /^(active|confirmed|completed|paid|discharged|available|yes)$/i.test(
        label,
      )
        ? "positive"
        : /cancelled|inactive|failed|no$/i.test(label)
          ? "negative"
          : /pending|partial|admitted|scheduled/i.test(label)
            ? "pending"
            : "neutral";
    return (
      <span className={`record-status ${tone}`}>
        <i />
        {label}
      </span>
    );
  }
  if (name === "name")
    return (
      <span className="record-name">
        <span className="avatar">{String(value)[0]}</span>
        <b>{display(value)}</b>
      </span>
    );
  if (
    /At$|Date$/.test(name) &&
    typeof value === "string" &&
    !Number.isNaN(Date.parse(value))
  )
    return new Date(value).toLocaleString("en-IN", {
      day: "numeric",
      month: "short",
      year: "numeric",
      ...(/At$/.test(name) ? { hour: "2-digit", minute: "2-digit" } : {}),
    });
  return display(value);
}
async function request(url, method, body) {
  const r = await fetch(url, {
    method,
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(body),
  });
  const j = await r.json();
  if (!r.ok) throw Error(j.error || "Request failed");
  return j;
}
function Field({ f, value, onChange, user, model }) {
  const [options, setOptions] = useState([]);
  useEffect(() => {
    if (!f.ref || !can(user, f.ref)) return;
    fetch(`/api/${pathFor(f.ref)}?limit=100`)
      .then((r) => r.json())
      .then((j) => setOptions(j.rows || []))
      .catch(() => {});
  }, [f.ref, user]);
  const label = title(f.name.replace(/Id$/, ""));
  if (f.type === "b")
    return (
      <label className="check">
        <input
          type="checkbox"
          checked={
            value === true || (value === undefined && f.default === "true")
          }
          onChange={(e) => onChange(e.target.checked)}
        />
        {label}
      </label>
    );
  if (f.ref && options.length)
    return (
      <label>
        {label}
        <select
          required={!f.optional && f.default === null}
          value={value ?? ""}
          onChange={(e) =>
            onChange(e.target.value ? Number(e.target.value) : null)
          }
        >
          <option value="">Choose {label}</option>
          {value && !options.some((o) => o.id === Number(value)) && (
            <option value={value}>#{value}</option>
          )}
          {options.map((o) => (
            <option key={o.id} value={o.id}>
              #{o.id}{" "}
              {o.name || o.uhid || o.invoiceNo || o.description || o.code || ""}
            </option>
          ))}
        </select>
      </label>
    );
  const type =
    f.type === "d"
      ? "datetime-local"
      : f.ref || f.type === "i" || f.type === "m"
        ? "number"
        : f.name === "password"
          ? "password"
          : f.name === "email"
            ? "email"
            : "text";
  return (
    <label>
      {label}
      {f.type === "l" ? (
        <textarea
          required={!f.optional && f.default === null}
          value={value ?? ""}
          onChange={(e) => onChange(e.target.value)}
        />
      ) : (
        <input
          type={type}
          step={f.type === "m" ? "0.01" : type === "number" ? "1" : undefined}
          min={type === "number" ? 0 : undefined}
          required={!f.optional && f.default === null}
          placeholder={f.ref ? "Enter record ID" : (f.default ?? "")}
          value={
            f.type === "d" && value ? String(value).slice(0, 16) : (value ?? "")
          }
          onChange={(e) => onChange(e.target.value)}
        />
      )}
    </label>
  );
}
export default function ModuleTable({ model, user }) {
  const [data, setData] = useState(null),
    [q, setQ] = useState(""),
    [page, setPage] = useState(1),
    [editor, setEditor] = useState(null),
    [values, setValues] = useState({}),
    [busy, setBusy] = useState(false),
    [error, setError] = useState(""),
    [notice, setNotice] = useState(""),
    [workflow, setWorkflow] = useState(null);
  const url = "/api/" + pathFor(model);
  const write =
    can(user, model, true) &&
    !special.includes(model) &&
    !workflowOnly.includes(model) &&
    !["Role", "Permission", "RolePermission", "UserRole"].includes(model);
  const editable =
    write &&
    !immutable.includes(model) &&
    !["IPDAdmission", "Invoice", "InvoiceItem", "Expense"].includes(model);
  const fields = schema[model].filter(
    (f) =>
      !auto.includes(f.name) &&
      !(model === "Hospital" && ["code", "active"].includes(f.name)) &&
      !(f.name === "hospitalId" && !user.super) &&
      !(f.name === "branchId" && user.branchId) &&
      !(model === "IPDAdmission" && f.name === "status") &&
      !(model === "Invoice" && f.name === "status"),
  );
  const editFields =
    model === "User"
      ? [
          ...fields,
          {
            name: "password",
            type: "s",
            optional: !!editor?.id,
            default: null,
          },
        ]
      : fields;
  const columns = [
    "id",
    ...schema[model]
      .filter(
        (f) =>
          ![
            "passwordHash",
            "sessionVersion",
            "hospitalId",
            "branchId",
          ].includes(f.name) && f.type !== "l",
      )
      .map((f) => f.name),
  ].slice(0, 9);
  const load = useCallback(async () => {
    setError("");
    try {
      const r = await fetch(`${url}?q=${encodeURIComponent(q)}&page=${page}`);
      const j = await r.json();
      if (!r.ok) throw Error(j.error);
      setData(j);
    } catch (e) {
      setError(e.message);
    }
  }, [url, q, page]);
  useEffect(() => {
    const t = setTimeout(load, 250);
    return () => clearTimeout(t);
  }, [load]);
  function start(row) {
    setEditor(row || {});
    setValues(
      row
        ? Object.fromEntries(editFields.map((f) => [f.name, row[f.name]]))
        : Object.fromEntries(
            editFields
              .filter((f) => f.default !== null)
              .map((f) => [
                f.name,
                f.type === "b" ? f.default === "true" : f.default,
              ]),
          ),
    );
    setError("");
  }
  async function save(e) {
    e.preventDefault();
    setBusy(true);
    setError("");
    try {
      const body = {};
      for (const f of editFields) {
        let v = values[f.name];
        if (v === undefined || v === "") {
          if (f.optional && editor.id && f.name !== "password")
            body[f.name] = null;
          continue;
        }
        if (f.type === "d") v = new Date(v).toISOString();
        if (f.ref || f.type === "i") v = Number(v);
        body[f.name] = v;
      }
      await request(
        url + (editor.id ? "/" + editor.id : ""),
        editor.id ? "PATCH" : "POST",
        body,
      );
      setEditor(null);
      setNotice("Record saved.");
      load();
    } catch (e) {
      setError(e.message);
    } finally {
      setBusy(false);
    }
  }
  async function submitWorkflow(e) {
    e.preventDefault();
    setBusy(true);
    setError("");
    try {
      let endpoint =
        workflow.type === "role"
          ? "/api/admin/assign-role"
          : workflow.type === "reset"
            ? "/api/admin/reset-token"
            : `/api/ipd/${workflow.id}/${workflow.type}`;
      let body =
        workflow.type === "role"
          ? { userId: workflow.id, roleId: Number(values.roleId) }
          : workflow.type === "reset"
            ? { userId: workflow.id }
            : workflow.type === "allocate"
              ? { bedId: Number(values.bedId) }
              : { summary: values.summary, instructions: values.instructions };
      const result = await request(endpoint, "POST", body);
      setNotice(
        result.token
          ? `One-time reset token (expires in 30 minutes): ${result.token}`
          : "Action completed.",
      );
      setWorkflow(null);
      load();
    } catch (e) {
      setError(e.message);
    } finally {
      setBusy(false);
    }
  }
  return (
    <>
      <div className="page-heading module-hero">
        <div className="module-intro">
          <span className="module-emblem">
            <ClipboardList size={27} />
          </span>
          <div>
            <span className="eyebrow">MANAGEMENT / RECORD DIRECTORY</span>
            <h1>{model === "Hospital" ? "Hospital profile" : title(model)}</h1>
            <p className="muted">
              Search and manage authorized {title(model).toLowerCase()} records.
            </p>
          </div>
        </div>
        {write && model !== "Hospital" && (
          <button className="btn" onClick={() => start()}>
            <Plus size={18} /> Add record
          </button>
        )}
      </div>
      <div className="directory-insights">
        <article className="panel directory-insight">
          <span className="metric-icon teal">
            <Database size={20} />
          </span>
          <div>
            <small>{q ? "Matching records" : "Total records"}</small>
            <strong>{data ? data.total.toLocaleString("en-IN") : "—"}</strong>
          </div>
        </article>
        <article className="panel directory-insight">
          <span className="metric-icon blue">
            <Layers size={20} />
          </span>
          <div>
            <small>Records on this page</small>
            <strong>{data ? data.rows.length : "—"}</strong>
          </div>
        </article>
        <article className="panel directory-insight">
          <span className="metric-icon violet">
            <ShieldCheck size={20} />
          </span>
          <div>
            <small>Workspace access</small>
            <strong className="directory-access">
              {write ? "Record actions" : "View / workflow"}
            </strong>
          </div>
        </article>
      </div>
      <div className="panel records-panel">
        <div className="records-heading">
          <div>
            <h2>{title(model)} directory</h2>
            <p className="muted">Authorized records in your workspace</p>
          </div>
          {data && (
            <span className="record-count">
              <Database size={14} /> {data.total.toLocaleString("en-IN")}{" "}
              records
            </span>
          )}
        </div>
        <div className="table-tools">
          <div className="search">
            <Search size={18} />
            <input
              aria-label="Search records"
              placeholder="Search records…"
              value={q}
              onChange={(e) => {
                setQ(e.target.value);
                setPage(1);
              }}
            />
          </div>
          <div className="tool-actions">
            <button className="btn secondary" onClick={load}>
              <RefreshCw size={15} /> Refresh
            </button>
            <a
              className="btn secondary"
              href={`/api/reports/${pathFor(model)}?format=xlsx`}
            >
              <Download size={15} /> Excel
            </a>
            <a
              className="btn secondary"
              href={`/api/reports/${pathFor(model)}?format=pdf`}
            >
              <Download size={15} /> PDF
            </a>
            <button className="btn secondary" onClick={() => window.print()}>
              <Printer size={15} /> Print
            </button>
          </div>
        </div>
        {notice && (
          <p className="notice" role="status">
            {notice}
          </p>
        )}
        {error && !editor && !workflow && <p className="error">{error}</p>}
        {!data ? (
          <div className="skeleton" />
        ) : (
          <>
            <div className="table-scroll">
              <table>
                <thead>
                  <tr>
                    {columns.map((k) => (
                      <th key={k}>{title(k)}</th>
                    ))}
                    <th>Actions</th>
                  </tr>
                </thead>
                <tbody>
                  {data.rows.map((row) => (
                    <tr key={row.id}>
                      {columns.map((k) => (
                        <td key={k}>
                          <Cell name={k} value={row[k]} />
                        </td>
                      ))}
                      <td className="actions">
                        {model === "Patient" && (
                          <>
                            <a
                              className="icon-btn"
                              href={`/dashboard/patients/${row.id}`}
                              title="View patient"
                              aria-label="View patient"
                            >
                              <Eye size={17} />
                            </a>
                            <a
                              className="icon-btn"
                              href={`/patient-print/${row.id}`}
                              target="_blank"
                              rel="noopener noreferrer"
                              title="Print patient sheet / PDF"
                              aria-label="Print patient sheet / PDF"
                            >
                              <Printer size={17} />
                            </a>
                          </>
                        )}
                        {editable && (
                          <button
                            className="icon-btn"
                            title="Edit"
                            onClick={() => start(row)}
                          >
                            <Pencil size={16} />
                          </button>
                        )}
                        {model === "IPDAdmission" &&
                          write &&
                          row.status === "ADMITTED" && (
                            <>
                              {["allocate", "discharge"].map((type) => (
                                <button
                                  className="link-btn"
                                  key={type}
                                  onClick={() => {
                                    setValues({});
                                    setWorkflow({ id: row.id, type });
                                    setError("");
                                  }}
                                >
                                  {type === "allocate"
                                    ? "Allocate / transfer bed"
                                    : "Discharge"}
                                </button>
                              ))}
                            </>
                          )}
                        {model === "User" && write && (
                          <>
                            {["role", "reset"].map((type) => (
                              <button
                                className="link-btn"
                                key={type}
                                onClick={() => {
                                  setValues({});
                                  setWorkflow({ id: row.id, type });
                                  setError("");
                                }}
                              >
                                {type === "role"
                                  ? "Assign role"
                                  : "Reset token"}
                              </button>
                            ))}
                          </>
                        )}
                      </td>
                    </tr>
                  ))}
                  {!data.rows.length && (
                    <tr>
                      <td colSpan={columns.length + 1} className="empty">
                        <div className="empty-state">
                          <ClipboardList size={30} />
                          <strong>No records found</strong>
                          <span>
                            Try changing your search or add an authorized
                            record.
                          </span>
                        </div>
                      </td>
                    </tr>
                  )}
                </tbody>
              </table>
            </div>
            <div className="pagination">
              <span>
                {data.total} records · Page {page} of{" "}
                {Math.max(1, Math.ceil(data.total / data.limit))}
              </span>
              <div>
                <button
                  className="btn secondary"
                  disabled={page <= 1}
                  onClick={() => setPage(page - 1)}
                >
                  <ArrowLeft size={14} /> Previous
                </button>
                <button
                  className="btn secondary"
                  disabled={page * data.limit >= data.total}
                  onClick={() => setPage(page + 1)}
                >
                  Next <ArrowRight size={14} />
                </button>
              </div>
            </div>
          </>
        )}
      </div>
      {(editor || workflow) && (
        <div className="modal-backdrop">
          <section className="modal" role="dialog" aria-modal="true">
            <div className="modal-head">
              <div>
                <span className="eyebrow">RECORD MANAGEMENT</span>
                <h2>
                  {workflow
                    ? title(workflow.type)
                    : editor.id
                      ? "Edit " + title(model)
                      : "Add " + title(model)}
                </h2>
              </div>
              <button
                aria-label="Close"
                className="icon-btn"
                onClick={() => {
                  setEditor(null);
                  setWorkflow(null);
                  setError("");
                }}
              >
                <X />
              </button>
            </div>
            <form className="form" onSubmit={workflow ? submitWorkflow : save}>
              {workflow ? (
                <>
                  {workflow.type === "role" ? (
                    <Field
                      f={{
                        name: "roleId",
                        ref: "Role",
                        type: "Role",
                        optional: false,
                        default: null,
                      }}
                      value={values.roleId}
                      user={user}
                      onChange={(v) => setValues({ ...values, roleId: v })}
                    />
                  ) : workflow.type === "allocate" ? (
                    <Field
                      f={{
                        name: "bedId",
                        ref: "Bed",
                        type: "Bed",
                        optional: false,
                        default: null,
                      }}
                      value={values.bedId}
                      user={user}
                      onChange={(v) => setValues({ ...values, bedId: v })}
                    />
                  ) : workflow.type === "discharge" ? (
                    <>
                      <label>
                        Summary
                        <textarea
                          required
                          value={values.summary || ""}
                          onChange={(e) =>
                            setValues({ ...values, summary: e.target.value })
                          }
                        />
                      </label>
                      <label>
                        Instructions
                        <textarea
                          value={values.instructions || ""}
                          onChange={(e) =>
                            setValues({
                              ...values,
                              instructions: e.target.value,
                            })
                          }
                        />
                      </label>
                    </>
                  ) : (
                    <p>
                      Generate a one-time password reset token for this user.
                      Share it securely.
                    </p>
                  )}
                </>
              ) : (
                <div className="form-grid">
                  {editFields.map((f) => (
                    <Field
                      key={f.name}
                      f={f}
                      value={values[f.name]}
                      user={user}
                      model={model}
                      onChange={(v) =>
                        setValues((old) => ({ ...old, [f.name]: v }))
                      }
                    />
                  ))}
                </div>
              )}
              {error && (
                <p className="error" role="alert">
                  {error}
                </p>
              )}
              <button className="btn" disabled={busy}>
                {busy ? "Saving…" : workflow ? "Confirm action" : "Save record"}
              </button>
            </form>
          </section>
        </div>
      )}
    </>
  );
}
