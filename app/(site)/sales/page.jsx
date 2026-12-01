import {db} from '../../../lib/db.js';
import SalesLanding from '../../../components/SalesLanding.jsx';
import './sales.css';
export const dynamic='force-dynamic';
export const metadata={title:'Hospital & Clinic Software | Book a Demo | Vansh HMIS',description:'Explore Vansh HMIS hospital, clinic, diagnostics and enterprise software. Request a personalized demonstration.'};
export default async function SalesPage(){const [plans,cms]=await Promise.all([db.subscriptionPlan.findMany({where:{active:true},orderBy:{monthlyPaise:'asc'}}),db.websitePage.findFirst({where:{slug:'sales',published:true}})]);return <SalesLanding plans={plans} cms={cms}/>}
