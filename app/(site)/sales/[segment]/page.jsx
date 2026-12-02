import {db} from '../../../../lib/db.js';
import {optionalWebsitePage} from '../../../../lib/public-cms.js';
import {notFound} from 'next/navigation';
import SalesLanding from '../../../../components/SalesLanding.jsx';
import {salesSegments} from '../../../../lib/sales-content.js';
import '../sales.css';
export const dynamic='force-dynamic';
export async function generateMetadata({params}){const {segment}=await params;if(!Object.hasOwn(salesSegments,segment))return {};const s=salesSegments[segment];return {title:`${s.eyebrow} | Vansh HMIS`,description:s.description};}
export default async function SalesSegmentPage({params}){const {segment}=await params;if(!Object.hasOwn(salesSegments,segment))notFound();const cms=await optionalWebsitePage(db,`sales-${segment}`);return <SalesLanding segment={segment} cms={cms}/>}
