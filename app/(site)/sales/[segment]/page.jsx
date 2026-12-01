import {db} from '../../../../lib/db.js';
import {notFound} from 'next/navigation';
import SalesLanding from '../../../../components/SalesLanding.jsx';
import {salesSegments} from '../../../../lib/sales-content.js';
import '../sales.css';
export const dynamic='force-dynamic';
export async function generateMetadata({params}){const {segment}=await params;if(!Object.hasOwn(salesSegments,segment))return {};const s=salesSegments[segment];return {title:`${s.eyebrow} | Vansh HMIS`,description:s.description};}
export default async function SalesSegmentPage({params}){const {segment}=await params;if(!Object.hasOwn(salesSegments,segment))notFound();const [plans,cms]=await Promise.all([db.subscriptionPlan.findMany({where:{active:true},orderBy:{monthlyPaise:'asc'}}),db.websitePage.findFirst({where:{slug:`sales-${segment}`,published:true}})]);return <SalesLanding segment={segment} plans={plans} cms={cms}/>}
