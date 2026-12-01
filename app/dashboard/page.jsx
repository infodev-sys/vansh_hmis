import Dashboard from '../../components/Dashboard.jsx';
import {session} from '../../lib/auth.js';
import {redirect} from 'next/navigation';
export default async function Page(){const user=await session();if(!user)redirect('/login');return <Dashboard user={user}/>}
