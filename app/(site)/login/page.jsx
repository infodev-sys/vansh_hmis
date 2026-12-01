import LoginHub from '../../../components/LoginHub.jsx';
import {demoDirectoryEnabled,loginGroups} from '../../../lib/login-directory.js';
export const dynamic='force-dynamic';
export const metadata = { title: 'All Account Logins | Vansh HMIS' };
export default function LoginPage() {
  const showDemo=demoDirectoryEnabled();
  return <LoginHub groups={loginGroups(showDemo)} showDemo={showDemo}/>;
}
