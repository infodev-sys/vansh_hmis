'use client';
import {useState,useRef} from 'react';
import Link from 'next/link';
import {ArrowRight,Building2,Check,HeartPulse,ShieldCheck,Stethoscope,Users,BriefcaseBusiness,FlaskConical,UserRound} from 'lucide-react';
import AuthFrame from './AuthFrame.jsx';
import {Login} from './PublicForms.jsx';
import './login-directory.css';
const groupIcons=[Building2,Stethoscope,FlaskConical,BriefcaseBusiness];
export default function LoginHub({groups,showDemo}) {
  const [selected,setSelected]=useState(null);
  const formRef=useRef(null);
  function choose(role){
    setSelected(role);
    // Focus after React commits the selected role to the form.
    requestAnimationFrame(()=>{const input=formRef.current?.querySelector('input[type="email"]');input?.focus({preventScroll:true});formRef.current?.scrollIntoView({block:'nearest',behavior:window.matchMedia('(prefers-reduced-motion: reduce)').matches?'auto':'smooth'});});
  }
  const directory=<div className="login-directory" aria-label="Available login roles">
    <div className="login-directory-heading"><div><span className="directory-kicker">UNIFIED ACCESS</span><h3>Choose your workspace</h3><p>Select your staff role or open the patient portal.</p></div><span className="directory-count">{groups.reduce((n,g)=>n+g.roles.length,0)+1} access options</span></div>
    <Link className="patient-access-tile" href={showDemo?'/patient-portal?demo=1':'/patient-portal'}><span className="login-role-icon"><HeartPulse size={23}/></span><span><strong>Patient login</strong><small>{showDemo?'patient@demo.invalid':'Appointments, reports and billing'}</small></span><ArrowRight size={19}/></Link>
    {groups.map((group,i)=>{const Icon=groupIcons[i]||Users;return <section className="login-role-group" key={group.name}><h4><Icon size={16}/>{group.name}</h4><div className="login-role-grid">{group.roles.map(role=><button type="button" aria-pressed={selected?.code===role.code} className={`login-role-tile ${selected?.code===role.code?'is-selected':''}`} key={role.code} onClick={()=>choose(role)}><span><strong>{role.label}</strong>{showDemo&&<small>{role.demoEmail||'Configured admin email'}</small>}</span>{selected?.code===role.code?<Check size={15}/>:<ArrowRight size={14}/>}</button>)}</div></section>})}
    {showDemo&&<div className="login-demo-note"><ShieldCheck size={17}/><span>Local demo directory. Use <b>DEMO_PASSWORD</b> from your .env for seeded demo accounts. The configured hospital administrator uses their own email and password. Passwords are never displayed.</span></div>}
  </div>;
  return <AuthFrame mode="staff" title={selected?`${selected.label} login`:'Welcome back.'} description={selected?'Enter your authorized staff credentials to access your workspace.':'Choose a login role or sign in directly with your staff credentials.'} storyExtra={directory} variant="directory" footer={<Link className="auth-recovery" href="/forgot-password">Forgot password?</Link>}>
    <div ref={formRef}><div className="login-selected"><UserRound size={18}/><span>{selected?selected.label:'All staff accounts'}</span>{selected&&<button type="button" onClick={()=>setSelected(null)}>Clear selection</button>}</div>
    <Login key={selected?.code||'all'} defaultEmail={selected?.demoEmail||''}/>
    {showDemo&&selected&&<p className="login-form-hint">{selected.code==='SUPER_ADMIN'?'Use SUPER_ADMIN_EMAIL and SUPER_ADMIN_PASSWORD from your local configuration.':'Use the DEMO_PASSWORD configured when this demo account was seeded.'}</p>}</div>
  </AuthFrame>;
}
