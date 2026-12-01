import Link from 'next/link';
import { ArrowLeft, ArrowRight, CalendarDays, ClipboardPlus, HeartPulse, LockKeyhole, ShieldCheck, Stethoscope, Users, Wallet } from 'lucide-react';
import './auth-frame.css';

const content = {
  staff: {
    label: 'STAFF WORKSPACE', headline: <>Connected teams.<br/>Better care.</>,
    description: 'Manage the daily operations of your hospital from one connected clinical workspace.',
    features: [[Users, 'Patient management', 'Registration and patient workflows'], [Stethoscope, 'Clinical operations', 'OPD, IPD and department workspaces'], [ShieldCheck, 'Role-based access', 'Access based on staff permissions']],
    switchLabel: 'Are you a patient?', switchText: 'Patient portal', switchHref: '/patient-portal'
  },
  patient: {
    label: 'PATIENT WORKSPACE', headline: <>Your health.<br/>Closer to you.</>,
    description: 'Stay connected to your hospital and access the information it has released to your account.',
    features: [[CalendarDays, 'Appointments', 'Review your appointment history'], [ClipboardPlus, 'Medical records', 'View hospital-released reports and prescriptions'], [Wallet, 'Billing history', 'Review your invoices and payments']],
    switchLabel: 'Are you hospital staff?', switchText: 'Staff login', switchHref: '/login'
  }
};

export default function AuthFrame({ mode = 'staff', title, description, children, footer, storyExtra, variant }) {
  const c = content[mode];
  return <main className={`auth-page auth-${mode}${variant?` auth-${variant}`:''}`}>
    <div className="auth-inner">
      <section className="auth-story" aria-label={c.label}>
        <Link href="/" className="auth-back"><ArrowLeft size={17}/> Back to website</Link>
        <div className="auth-story-content">
          <div className="auth-brandline"><span className="auth-brandmark"><HeartPulse size={30}/></span><span>VANSH HMIS<small>HEALTHCARE PLATFORM</small></span></div>
          <span className="auth-kicker"><span/> {c.label}</span>
          <h2>{c.headline}</h2>
          <p>{c.description}</p>
          {storyExtra || <div className="auth-features">{c.features.map(([Icon, label, detail]) => <div className="auth-feature" key={label}><span><Icon size={22}/></span><div><strong>{label}</strong><small>{detail}</small></div></div>)}</div>}
        </div>
        <div className="auth-story-footer"><ShieldCheck size={18}/> Powered by Vansh Marketplace</div>
      </section>
      <section className="auth-card" aria-labelledby={`auth-title-${mode}`}>
        <div className="auth-card-icon"><LockKeyhole size={27}/></div>
        <span className="auth-card-kicker">{c.label}</span>
        <h1 id={`auth-title-${mode}`}>{title}</h1>
        <p className="auth-description">{description}</p>
        {children}
        {footer}
        <div className="auth-access-note"><ShieldCheck size={19}/><span>Access is limited to authorized accounts. Keep your login credentials private.</span></div>
        <div className="auth-switch"><span>{c.switchLabel}</span><Link href={c.switchHref}>{c.switchText} <ArrowRight size={15}/></Link></div>
      </section>
    </div>
  </main>;
}
