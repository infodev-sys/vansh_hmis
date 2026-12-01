import PatientPortal from '../../../components/PatientPortal.jsx';
import {demoDirectoryEnabled} from '../../../lib/login-directory.js';
export const dynamic='force-dynamic';
export const metadata={title:'Patient Portal | Vansh HMIS'};
export default async function Page({searchParams}){const query=await searchParams;return <PatientPortal demoEmail={demoDirectoryEnabled()&&query?.demo==='1'?'patient@demo.invalid':''}/>;}
