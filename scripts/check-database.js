import 'dotenv/config';
import {db} from '../lib/db.js';
import {models} from '../lib/mysql-schema.js';
import {auditSchema} from '../lib/database-audit.js';

try {
  const [server] = await db.$queryRaw`SELECT DATABASE() AS databaseName, @@lower_case_table_names AS caseMode`;
  const columns = await db.$queryRaw`SELECT c.TABLE_NAME AS tableName, c.COLUMN_NAME AS columnName FROM information_schema.COLUMNS c JOIN information_schema.TABLES t ON t.TABLE_SCHEMA=c.TABLE_SCHEMA AND t.TABLE_NAME=c.TABLE_NAME WHERE c.TABLE_SCHEMA=DATABASE() AND t.TABLE_TYPE='BASE TABLE'`;
  const result = auditSchema(Object.entries(models).map(([name,m])=>({name,fields:Object.keys(m.fields).map(name=>({name,kind:'scalar'}))})), columns, Number(server.caseMode)!==0);
  console.log('Connected database:', server.databaseName);
  console.log('Expected model tables:', result.expectedTables);
  console.log('Missing tables:', result.missingTables.length, result.missingTables.join(', ') || '(none)');
  console.log('Missing columns:', result.missingColumns.length, result.missingColumns.join(', ') || '(none)');
  const history = columns.some(c=>c.tableName.toLowerCase()==='_prisma_migrations');
  console.log('Migration history table visible:', history ? 'yes' : 'no');
  if(result.missingTables.length || result.missingColumns.length){
    console.error('Schema is incomplete or the database user lacks metadata visibility. Check DATABASE_URL, permissions and migration history. No changes were made.');
    process.exitCode=1;
  } else console.log('Table/column presence check passed. This does not verify indexes, constraints, types or migration history.');
} catch(error) {
  // Do not print credentials or connection URLs from exception messages.
  console.error('Database check failed:',error.code || error.errorCode || error.name || 'Unknown error');
  console.error('Check connection settings, privileges and MySQL connection.');
  process.exitCode=1;
} finally { await db.$disconnect(); }
