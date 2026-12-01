import Link from "next/link";
import { notFound, redirect } from "next/navigation";
import {
  ArrowLeft,
  Printer,
  UserRound,
  Hospital,
  CalendarDays,
  Activity,
  Receipt,
  ClipboardList,
} from "lucide-react";
import { session } from "../../../../lib/auth.js";
import { can } from "../../../../lib/modules.js";
import { canOpenPatientReport } from "../../../../lib/patient-report-rules.js";
import {
  loadPatient,
  patientHistory,
  auditPatient,
} from "../../../../lib/patient-view.js";
import { ageLabel, dateLabel } from "../../../../lib/patient-print-rules.js";
import "./patient-detail.css";
export const dynamic = "force-dynamic";
const val = (x) => (x == null || x === "" ? "—" : String(x));
function Fields({ items }) {
  return (
    <dl className="pv-fields">
      {items.map(([label, value]) => (
        <div key={label}>
          <dt>{label}</dt>
          <dd>{val(value)}</dd>
        </div>
      ))}
    </dl>
  );
}
function Records({ title, icon: Icon, rows, columns, renderAction }) {
  if (rows === null) return null;
  return (
    <section className="panel pv-record">
      <header>
        <Icon size={21} />
        <div>
          <h2>{title}</h2>
          <p className="muted">Latest 25 records · authorized access</p>
        </div>
      </header>
      {rows.length ? (
        <div className="table-scroll">
          <table>
            <thead>
              <tr>
                {columns.map(([label]) => (
                  <th key={label}>{label}</th>
                ))}
                {renderAction && <th>Action</th>}
              </tr>
            </thead>
            <tbody>
              {rows.map((r) => (
                <tr key={r.id}>
                  {columns.map(([label, get]) => (
                    <td key={label}>{val(get(r))}</td>
                  ))}
                  {renderAction && <td>{renderAction(r)}</td>}
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      ) : (
        <p className="pv-empty muted">No records found.</p>
      )}
    </section>
  );
}
export default async function Page({ params }) {
  const { id } = await params;
  const user = await session();
  if (!user) redirect("/login");
  const p = await loadPatient(user, id);
  if (!p) notFound();
  const h = await patientHistory(user, p);
  await auditPatient(user, p, "PATIENT_VIEW");
  const url = `/patient-print/${p.id}`;
  return (
    <div className="pv-page">
      <Link className="btn secondary pv-back" href="/dashboard/patient">
        <ArrowLeft size={16} /> Back to patients
      </Link>
      <section className="pv-hero">
        <div className="pv-avatar">
          <UserRound size={34} />
        </div>
        <div className="pv-identity">
          <span className="eyebrow">PATIENT PROFILE / {p.uhid}</span>
          <h1>{p.name}</h1>
          <p>
            {p.rel_hospitalId.name} · {p.rel_branchId.name}
          </p>
          <span>
            {ageLabel(p.dob)} · {val(p.gender)} · Blood group{" "}
            {val(p.bloodGroup)}
          </span>
        </div>
        {canOpenPatientReport(user) && (
          <Link
            className="btn secondary"
            href={`/dashboard/patient-reports/${p.id}`}
          >
            <ClipboardList size={18} /> Complete report
          </Link>
        )}
        <a
          className="btn pv-print"
          href={url}
          target="_blank"
          rel="noopener noreferrer"
        >
          <Printer size={18} /> Print patient sheet / PDF
        </a>
      </section>
      <div className="pv-grid">
        <section className="panel pv-card">
          <header>
            <UserRound size={20} />
            <h2>Patient information</h2>
          </header>
          <Fields
            items={[
              ["UHID", p.uhid],
              ["Date of birth", dateLabel(p.dob)],
              ["Age", ageLabel(p.dob)],
              ["Gender", p.gender],
              ["Blood group", p.bloodGroup],
              ["Phone", p.phone],
              ["Email", p.email],
              ["Emergency contact", p.emergencyContact],
              ["Address", p.address],
              ["Registered", dateLabel(p.createdAt, true)],
            ]}
          />
        </section>
        <section className="panel pv-card">
          <header>
            <Hospital size={20} />
            <h2>Hospital information</h2>
          </header>
          <Fields
            items={[
              ["Hospital", p.rel_hospitalId.name],
              ["Hospital code", p.rel_hospitalId.code],
              ["Branch", p.rel_branchId.name],
              ["Address", p.rel_branchId.address || p.rel_hospitalId.address],
              ["Telephone", p.rel_hospitalId.phone],
              ["Email", p.rel_hospitalId.email],
            ]}
          />
          {can(user, "ClinicalNote") && (
            <>
              <h3>Clinical background</h3>
              <Fields
                items={[
                  ["Medical history", p.medicalHistory],
                  ["Allergies", p.allergies],
                ]}
              />
            </>
          )}
        </section>
      </div>
      <Records
        title="OPD visits"
        icon={Activity}
        rows={h.visits}
        columns={[
          ["Visit no.", (r) => r.visitNo],
          ["Date", (r) => dateLabel(r.createdAt, true)],
          ["Doctor", (r) => r.rel_doctorId?.name],
          ["Status", (r) => r.status],
        ]}
        renderAction={(r) => (
          <a
            className="btn secondary pv-row-print"
            href={`${url}?visit=${r.id}`}
            target="_blank"
            rel="noopener noreferrer"
          >
            <Printer size={15} /> Print visit
          </a>
        )}
      />
      <Records
        title="Appointments"
        icon={CalendarDays}
        rows={h.appointments}
        columns={[
          ["Date", (r) => dateLabel(r.startAt, true)],
          ["Doctor", (r) => r.rel_doctorId?.name],
          ["Status", (r) => r.status],
        ]}
      />
      <Records
        title="IPD admissions"
        icon={Hospital}
        rows={h.admissions}
        columns={[
          ["Admission no.", (r) => r.admissionNo],
          ["Admitted", (r) => dateLabel(r.admittedAt, true)],
          ["Doctor", (r) => r.rel_doctorId?.name],
          ["Status", (r) => r.status],
        ]}
      />
      <Records
        title="Prescriptions"
        icon={ClipboardList}
        rows={h.prescriptions}
        columns={[
          ["Record", (r) => `#${r.id}`],
          ["Date", (r) => dateLabel(r.createdAt, true)],
          ["Doctor", (r) => r.rel_doctorId?.name],
        ]}
      />
      <Records
        title="Billing history"
        icon={Receipt}
        rows={h.invoices}
        columns={[
          ["Invoice", (r) => r.invoiceNo],
          ["Date", (r) => dateLabel(r.createdAt)],
          ["Total (₹)", (r) => r.total],
          ["Paid (₹)", (r) => r.paid],
          ["Status", (r) => r.status],
        ]}
      />
    </div>
  );
}
