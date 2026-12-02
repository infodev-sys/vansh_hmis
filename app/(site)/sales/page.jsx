import {db} from '../../../lib/db.js';
import {optionalWebsitePage} from '../../../lib/public-cms.js';
import SalesLanding from '../../../components/SalesLanding.jsx';
import './sales.css';
export const dynamic='force-dynamic';
export const metadata={title:'Hospital & Clinic Software | Book a Demo | Vansh HMIS',description:'Explore Vansh HMIS hospital, clinic, diagnostics and enterprise software. Request a personalized demonstration.'};
export default async function SalesPage(){const cms=await optionalWebsitePage(db,'sales');return <SalesLanding cms={cms}/>}
