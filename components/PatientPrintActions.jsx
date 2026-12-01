'use client';
import {Printer,ArrowLeft} from 'lucide-react';
export default function PatientPrintActions({patientId,visit}){return <div className="pp-toolbar"><a href={`/dashboard/patients/${patientId}`} className="btn secondary"><ArrowLeft size={17}/> Patient profile</a><div><strong>{visit?'OPD visit sheet':'Patient consultation sheet'}</strong><small>A4 · Select Save as PDF in the print dialog</small></div><button className="btn" onClick={()=>window.print()}><Printer size={18}/> Print / Save PDF</button></div>}
