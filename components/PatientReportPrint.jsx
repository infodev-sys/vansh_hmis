'use client';
import {Printer} from 'lucide-react';
export default function PatientReportPrint(){return <button className="btn secondary" onClick={()=>window.print()}><Printer size={17}/> Print / Save PDF</button>}
