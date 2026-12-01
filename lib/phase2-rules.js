// Pure workflow rules, independently testable without a database.
export function fefo(batches,quantity,now=new Date()){
 if(!Number.isSafeInteger(quantity)||quantity<1)throw Error('Quantity must be a positive integer');
 let remaining=quantity;const allocation=[];
 for(const batch of [...batches].filter(b=>new Date(b.expiryDate)>now&&b.quantity>0).sort((a,b)=>new Date(a.expiryDate)-new Date(b.expiryDate)||a.id-b.id)){
  const take=Math.min(remaining,batch.quantity);if(take)allocation.push({batch,quantity:take});remaining-=take;if(!remaining)break;
 }if(remaining)throw Error('Insufficient unexpired stock');return allocation;
}
export const labTransitions={ORDERED:'BILLED',BILLED:'COLLECTED',COLLECTED:'RESULT_ENTERED',RESULT_ENTERED:'APPROVED'};
export const radiologyTransitions={ORDERED:'BILLED',BILLED:'RESULT_ENTERED',RESULT_ENTERED:'APPROVED'};
export function allowedTransition(transitions,from,to){return transitions[from]===to;}
