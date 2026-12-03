import {session} from '../../../lib/auth.js';
import {redirect,notFound} from 'next/navigation';
import {canManageDemoBookings} from '../../../lib/demo-booking.js';
import DemoBookings from '../../../components/DemoBookings.jsx';
import './demo-bookings.css';
export const dynamic='force-dynamic';
export default async function Page(){const u=await session();if(!u)redirect('/login');if(!canManageDemoBookings(u))notFound();return <DemoBookings/>;}
