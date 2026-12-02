import {db} from '../../../lib/db.js';
import {optionalWebsitePage} from '../../../lib/public-cms.js';
import SalesLanding from '../../../components/SalesLanding.jsx';
import './sales.css';
export const dynamic='force-dynamic';
export const metadata={title:'Hospital Management Software | Free Demo | Vansh HMIS',description:'Manage patient registration, OPD, IPD, pharmacy, billing and UHID-based reports with Vansh HMIS Single Hospital Edition. Request a free personalized demo.'};
export default async function SalesPage(){const cms=await optionalWebsitePage(db,'sales');return <SalesLanding cms={cms}/>}
