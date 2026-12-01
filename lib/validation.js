import { z } from 'zod';
import { schema } from './schema-meta.js';
import { fail } from './auth.js';
export function validate(model,input,partial=false){const fields={};for(const f of schema[model]){let v=f.ref||f.type==='i'?z.coerce.number().int().safe():f.type==='m'?z.union([z.string(),z.number()]).transform(String).refine(x=>/^\d{1,12}(\.\d{1,2})?$/.test(x),'Invalid monetary amount'):f.type==='d'?z.coerce.date():f.type==='b'?z.boolean():z.string().trim().min(1).max(f.type==='l'?16000:150);if(f.ref)v=v.refine(n=>n>0,'Select a record');if(f.name==='email')v=z.string().email().max(150).transform(v=>v.toLowerCase());if(f.optional)v=v.nullable().optional();if(f.default!==null||partial)v=v.optional();fields[f.name]=v;}const data=z.object(fields).parse(input);return data;}
export function interval(start,end){if(!(start instanceof Date)||!(end instanceof Date)||end<=start)fail(400,'End time must be later than start time');}
