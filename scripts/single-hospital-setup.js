import 'dotenv/config';
import {db} from '../lib/db.js';
import {configureHospital} from '../lib/single-hospital-setup.js';
configureHospital(db).then(x=>console.log('Hospital configured:',x.hospital.name,'Administrator:',x.adminEmail)).catch(e=>{console.error(e.message);process.exitCode=1}).finally(()=>db.$disconnect());
