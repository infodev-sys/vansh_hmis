import {session} from '../../../lib/auth.js';import {redirect,notFound} from 'next/navigation';import SaaS from '../../../components/SaaS.jsx';
export const dynamic='force-dynamic';export default async function Page(){const u=await session();if(!u)redirect('/login');if(!u.roles.includes('HOSPITAL_ADMIN'))notFound();return <SaaS/>;}
