// Send only business enquiry metadata to the configured owner; never send free-text or patient records.
export const whatsappConfig=(env=process.env)=>{
 const number=(env.DEMO_WHATSAPP_TO||'').replace(/^\+/,'').trim();
 const phoneId=(env.DEMO_WHATSAPP_PHONE_ID||'').trim(),version=(env.DEMO_WHATSAPP_API_VERSION||'').trim();
 const token=(env.DEMO_WHATSAPP_TOKEN||'').trim(),name=(env.DEMO_WHATSAPP_TEMPLATE||'').trim();
 const language=(env.DEMO_WHATSAPP_LANGUAGE||'en_US').trim();
 return /^[1-9]\d{7,14}$/.test(number)&&/^\d+$/.test(phoneId)&&/^v\d+\.\d+$/.test(version)&&token&&/^[a-z0-9_]+$/.test(name)&&/^[a-z]{2}(?:_[A-Z]{2})?$/.test(language)?{number,phoneId,version,token,name,language}:null;
};
const clean=v=>String(v||'Not provided').replace(/\s+/g,' ').trim().slice(0,150)||'Not provided';
export function whatsappPayload(row,config){
 return {messaging_product:'whatsapp',to:config.number,type:'template',template:{name:config.name,language:{code:config.language},components:[{type:'body',parameters:[row.id,row.hospital,row.name,row.phone,row.email].map(v=>({type:'text',text:clean(v)}))}]}};
}
export async function notifyDemoBooking(client,id,{env=process.env,fetcher=fetch}={}){
 const d=client.demoRequest,config=whatsappConfig(env);
 // Atomic claim avoids parallel sends from two admin requests.
 const eligible={id,whatsappStatus:{in:['PENDING','FAILED','NOT_CONFIGURED']}};
 if(!config){await d.updateMany({where:eligible,data:{whatsappStatus:'NOT_CONFIGURED'}});return 'NOT_CONFIGURED';}
 const claim=await d.updateMany({where:eligible,data:{whatsappStatus:'SUBMITTING',whatsappError:null}});
 if(!claim.count)return (await d.findUnique({where:{id},select:{whatsappStatus:true}}))?.whatsappStatus||'NOT_FOUND';
 const row=await d.findUnique({where:{id}});
 let status='FAILED',reason='Request rejected by WhatsApp',providerId=null;
 try{
  const response=await fetcher('https://graph.facebook.com/'+config.version+'/'+config.phoneId+'/messages',{method:'POST',headers:{Authorization:'Bearer '+config.token,'Content-Type':'application/json'},body:JSON.stringify(whatsappPayload(row,config)),signal:AbortSignal.timeout(8000),redirect:'error'});
  const body=await response.json().catch(()=>null);
  if(response.ok&&body?.messages?.[0]?.id){status='ACCEPTED';providerId=String(body.messages[0].id).slice(0,255);reason=null;}
  else if(response.ok||response.status>=500){status='UNKNOWN';reason='Delivery acceptance uncertain; verify in WhatsApp before retrying.';}
  else reason='WhatsApp rejected request (HTTP '+response.status+'). Check credentials, template and number.';
 }catch{status='UNKNOWN';reason='WhatsApp response unavailable; verify in WhatsApp.';}
 await d.updateMany({where:{id,whatsappStatus:'SUBMITTING'},data:{whatsappStatus:status,whatsappError:reason,whatsappMessageId:providerId}});
 return status;
}
