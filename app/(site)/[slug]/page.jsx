import { db } from "../../../lib/db.js";
import { notFound } from "next/navigation";
import Link from "next/link";
import { DemoForm } from "../../../components/PublicForms.jsx";
import {
  ArrowRight,
  Building2,
  Users,
  CalendarDays,
  Stethoscope,
  BedDouble,
  Receipt,
  ClipboardList,
  Pill,
  FlaskConical,
  ScanLine,
  Warehouse,
  HeartPulse,
  Layers,
  Headset,
} from "lucide-react";
export const dynamic = "force-dynamic";
const titles = {
  about: "About Vansh HMIS",
  features: "Platform features",
  "hospital-management-software": "Hospital management software",
  "clinic-management-software": "Clinic management software",
  solutions: "Solutions for connected healthcare",
  pricing: "Pricing for every care setting",
  "book-demo": "Book a free demo",
  contact: "Contact us",
  privacy: "Privacy policy",
  terms: "Terms and conditions",
  "reset-password": "Reset password",
  "forgot-password": "Forgot password",
};
const core = [
  [
    Users,
    "Patient management",
    "Organize registration, unique patient identifiers, contact details, visit history and patient records in a connected directory.",
  ],
  [
    CalendarDays,
    "Appointment management",
    "Coordinate doctor schedules, appointments and patient queues with a dedicated reception workspace.",
  ],
  [
    Stethoscope,
    "OPD and clinical care",
    "Record consultations, clinical notes, vital signs and clinician-entered prescriptions.",
  ],
  [
    BedDouble,
    "IPD and bed management",
    "Coordinate admissions, ward and room assignments, bed occupancy and discharge workflows.",
  ],
  [
    Receipt,
    "Billing and payments",
    "Create invoices, record collections and review pending balances in a centralized billing workspace.",
  ],
  [
    ClipboardList,
    "Medical records",
    "Bring clinical notes, prescriptions and patient histories together for authorized staff.",
  ],
];
const departments = [
  [
    Pill,
    "Pharmacy",
    "Manage medicine catalogs, stock batches, expiry tracking and dispensing.",
  ],
  [
    FlaskConical,
    "Laboratory",
    "Organize test orders, sample tracking, result entry and authorized report approvals.",
  ],
  [
    ScanLine,
    "Radiology",
    "Coordinate imaging orders, findings and report verification.",
  ],
  [
    Warehouse,
    "Inventory",
    "Track suppliers, stock receipts, transfers and inventory records.",
  ],
  [
    HeartPulse,
    "Emergency and OT",
    "Record emergency visits and coordinate theatre and surgery scheduling.",
  ],
  [
    Users,
    "HR and payroll",
    "Maintain employee records, attendance, salary structures and draft payroll.",
  ],
];
const care = [
  [
    Building2,
    "Hospitals",
    "Coordinate multiple clinical and administrative departments from a single hospital workspace.",
  ],
  [
    Stethoscope,
    "Clinics",
    "Simplify appointments, patient records, consultations and billing for outpatient facilities.",
  ],
  [
    Layers,
    "Multi-branch facilities",
    "Organize branches and their authorized teams using the hospital and branch architecture.",
  ],
];
const roles = [
  [
    Users,
    "Reception and administration",
    "Register patients, coordinate appointments and manage front-desk records.",
  ],
  [
    Stethoscope,
    "Doctors and nursing teams",
    "Record clinical encounters, admissions and care activities in their assigned workspaces.",
  ],
  [
    Receipt,
    "Accounts and operations",
    "Review billing, collections and operational information for authorized departments.",
  ],
];
const support = [
  [
    CalendarDays,
    "Personalized walkthrough",
    "Discuss your facility size, departments and workflow priorities.",
  ],
  [
    ClipboardList,
    "Module overview",
    "Explore the available workflows and identify what needs configuration or further implementation.",
  ],
  [
    Headset,
    "Implementation discussion",
    "Review deployment, training, data migration and support requirements with our team.",
  ],
];
const isLegal = (slug) => ["privacy", "terms"].includes(slug);
const isRecovery = (slug) =>
  ["forgot-password", "reset-password"].includes(slug);
const isForm = (slug) => ["book-demo", "contact"].includes(slug);
const intro = {
  about:
    "Vansh HMIS, powered by Vansh Marketplace, brings hospital and clinic workflows into one connected software platform.",
  features:
    "Explore the clinical, administrative and operational workspaces designed for your care team.",
  solutions:
    "Connect the people, records and departments that support everyday hospital operations.",
  "hospital-management-software":
    "A connected workspace for hospital reception, doctors, inpatient services, diagnostics and accounts.",
  "clinic-management-software":
    "Organize outpatient care with dedicated tools for appointments, patient registration, consultations and billing.",
  pricing:
    "Explore available subscription plans or discuss the requirements of your facility with our team.",
  "book-demo":
    "Tell us about your hospital or clinic to request a personalized software demonstration.",
  contact:
    "Share your requirements, questions or implementation enquiries with Vansh Marketplace.",
};
function Band({
  label,
  title,
  description,
  photo = "care",
  dark = false,
  children,
}) {
  return (
    <section
      className={`public-band${dark ? " band-dark" : ""}`}
      style={{ "--section-photo": `var(--photo-${photo})` }}
    >
      <div className="public-page-inner">
        <span className="eyebrow">{label}</span>
        <h2>{title}</h2>
        {description && <p className="public-description">{description}</p>}
        {children}
      </div>
    </section>
  );
}
function Cards({ items }) {
  return (
    <div className="feature-grid">
      {items.map(([Icon, title, copy]) => (
        <article className="feature-card" key={title}>
          <span className="section-card-icon">
            <Icon size={25} />
          </span>
          <h3>{title}</h3>
          <p>{copy}</p>
        </article>
      ))}
    </div>
  );
}
function CTA() {
  return (
    <Band
      label="LET'S CONNECT"
      title="Explore Vansh HMIS for your facility."
      description="Schedule a demonstration to review the available modules, your department requirements and implementation options."
      photo="interior"
      dark
    >
      <div className="public-page-actions">
        <Link href="/book-demo" className="btn">
          Book a free demo <ArrowRight size={18} />
        </Link>
        <Link href="/contact" className="btn secondary">
          Contact our team
        </Link>
      </div>
    </Band>
  );
}
export default async function Page({ params }) {
  const { slug } = await params;
  if (!Object.hasOwn(titles, slug)) notFound();
  const page = await db.websitePage.findFirst({
    where: { slug, published: true },
  });
  const plans =
    slug === "pricing"
      ? await db.subscriptionPlan.findMany({ where: { active: true } })
      : [];
  const legal = isLegal(slug),
    recovery = isRecovery(slug),
    form = isForm(slug);
  const heading = page?.title || titles[slug];
  return (
    <main className="public-content">
      <section className="public-page-hero" data-page={slug}>
        <div className="public-page-inner">
          <span className="eyebrow">
            VANSH HMIS /{" "}
            {legal
              ? "LEGAL"
              : recovery
                ? "ACCOUNT ACCESS"
                : "HEALTHCARE PLATFORM"}
          </span>
          <h1>{heading}</h1>
          {!legal && (
            <p className="page-copy">
              {page?.content ||
                intro[slug] ||
                "Manage your account access securely."}
            </p>
          )}
          {!legal && !recovery && !form && (
            <div className="public-page-actions">
              <Link href="/book-demo" className="btn">
                Book a free demo <ArrowRight size={18} />
              </Link>
              <Link
                href={slug === "features" ? "/solutions" : "/features"}
                className="btn secondary"
              >
                Explore the platform
              </Link>
            </div>
          )}
        </div>
      </section>
      {slug === "about" && (
        <>
          <Band
            label="01 / OUR PLATFORM"
            title="One connected platform for modern healthcare."
            description="Our goal is to simplify day-to-day administrative and clinical coordination, helping hospital teams organize information and work across departments."
            photo="tech"
          >
            <Cards items={core.slice(0, 3)} />
          </Band>
          <Band
            label="02 / WHO WE SERVE"
            title="Designed around different care settings."
            description="From a small outpatient clinic to a multi-department hospital, the platform brings together the workspaces your team needs."
            photo="ward"
            dark
          >
            <Cards items={care} />
          </Band>
          <Band
            label="03 / YOUR TEAMS"
            title="Connect the people behind patient care."
            description="Each department has a different responsibility. Role-based workspaces help staff focus on their assigned activities."
            photo="team"
          >
            <Cards items={roles} />
          </Band>
          <Band
            label="04 / IMPLEMENTATION"
            title="Build your digital hospital step by step."
            description="Review the available modules, configure your facility and validate workflows before operational deployment."
            photo="research"
            dark
          >
            <Cards items={support} />
          </Band>
          <CTA />
        </>
      )}
      {[
        "features",
        "solutions",
        "hospital-management-software",
        "clinic-management-software",
      ].includes(slug) && (
        <>
          <Band
            label="01 / CORE WORKFLOWS"
            title={
              slug === "clinic-management-software"
                ? "Simplify outpatient operations."
                : "Organize the patient journey."
            }
            description="Keep patient information, appointments and departmental records connected across authorized workspaces."
            photo="care"
          >
            <Cards
              items={
                slug === "clinic-management-software"
                  ? core.filter((_, i) => i !== 3)
                  : core
              }
            />
          </Band>
          {slug !== "clinic-management-software" && (
            <Band
              label="02 / DEPARTMENT WORKSPACES"
              title="A modular approach to hospital management."
              description="Explore the additional department modules. Confirm the current workflow and integration scope during your demo."
              photo="tech"
              dark
            >
              <Cards items={departments} />
            </Band>
          )}
          <Band
            label="03 / COLLABORATION"
            title="Support your clinical and administrative teams."
            description="Connect the day-to-day work of reception, care teams and accounts using role-based workspaces."
            photo="team"
          >
            <Cards items={roles} />
          </Band>
          <CTA />
        </>
      )}
      {slug === "pricing" && (
        <>
          <Band
            label="01 / SUBSCRIPTION PLANS"
            title="Choose a plan for your organization."
            description="Available plans and prices are managed by the platform administrator. Confirm final pricing and module availability with our team."
            photo="corridor"
          >
            <div className="feature-grid">
              {plans.map((p) => (
                <article className="feature-card price-card" key={p.id}>
                  <span className="section-card-icon">
                    <Building2 size={25} />
                  </span>
                  <h3>{p.name}</h3>
                  <h2>
                    {p.monthlyPaise
                      ? `₹${(p.monthlyPaise / 100).toLocaleString("en-IN")}/mo`
                      : "Custom pricing"}
                  </h2>
                  <p>
                    {p.modules.split(",").filter(Boolean).join(", ") ||
                      "Core modules"}
                  </p>
                  <Link className="btn" href="/book-demo">
                    Request plan <ArrowRight size={16} />
                  </Link>
                </article>
              ))}
              {!plans.length && (
                <article className="feature-card">
                  <h3>Tailored quotation</h3>
                  <p>
                    Request a quotation based on your facility requirements.
                  </p>
                  <Link className="btn" href="/book-demo">
                    Request a quotation
                  </Link>
                </article>
              )}
            </div>
          </Band>
          <Band
            label="02 / GETTING STARTED"
            title="Discuss your requirements before choosing a plan."
            photo="team"
            dark
          >
            <Cards items={support} />
          </Band>
          <CTA />
        </>
      )}
      {form && (
        <>
          <section className="public-band band-form">
            <div className="public-page-inner">
              <span className="eyebrow">TELL US ABOUT YOUR FACILITY</span>
              <h2>
                {slug === "contact"
                  ? "Send your enquiry."
                  : "Request your personalized demo."}
              </h2>
              <p className="public-description">
                Complete the form below. Your enquiry will be submitted to the
                existing Vansh HMIS enquiry system.
              </p>
              <DemoForm />
            </div>
          </section>
          <Band
            label="WHAT TO EXPECT"
            title="A discussion built around your needs."
            photo="team"
            dark
          >
            <Cards items={support} />
          </Band>
        </>
      )}
      {legal && (
        <section className="public-band band-legal">
          <div className="public-page-inner">
            <div className="public-legal-copy">
              {page?.content ||
                "This policy is not yet published. Please contact the platform administrator for more information."}
            </div>
          </div>
        </section>
      )}
      {recovery && (
        <section className="public-band band-form">
          <div className="public-page-inner">
            {slug === "reset-password" ? (
              <DemoForm reset />
            ) : (
              <div className="public-legal-copy">
                <h2>Request a reset token.</h2>
                <p>
                  Contact your administrator to request a one-time reset token.
                </p>
                <Link className="btn" href="/reset-password">
                  Already have a token?
                </Link>
              </div>
            )}
          </div>
        </section>
      )}
    </main>
  );
}
