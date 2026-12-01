import '../../components/enterprise-dashboard.css';
import { session } from '../../lib/auth.js';import { redirect } from 'next/navigation';import Shell from '../../components/Shell.jsx';
export const dynamic='force-dynamic';
export default async function Layout({children}){const user=await session();if(!user)redirect('/login');return <Shell user={user}>{children}</Shell>}
