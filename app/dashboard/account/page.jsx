import {session} from '../../../lib/auth.js';import Account from '../../../components/Account.jsx';export default async function Page(){return <Account user={await session()}/>}
