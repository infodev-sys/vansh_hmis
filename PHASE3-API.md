# Phase 3 API reference
All paths share the existing Next.js catch-all API except /api/health. JSON writes use Content-Type application/json. Staff requests use hmis_session; portal requests use separate hmis_patient cookie. JSON responses are no-store. Never expose provider secrets to frontend. No generic CRUD for Phase 3 records.

| Method | Path | Authorization / payload |
|---|---|---|
| GET | /api/health | Public readiness, database SELECT 1, no details |
| GET | /api/saas/overview | Platform admin or hospital admin; tenant-scoped overview |
| POST | /api/saas/plans | Platform: code, name, monthlyPaise, annualPaise, modules[], userLimit, branchLimit, active (optional) |
| POST | /api/saas/trial | Platform: hospitalId, planId, days (1–90) |
| POST | /api/saas/checkout | Hospital admin: planId, period MONTHLY/ANNUAL; returns provider order |
| POST | /api/saas/razorpay-webhook | Raw body, x-razorpay-signature, x-razorpay-event-id; payment.captured only |
| POST | /api/saas/support | Hospital admin: subject,message; platform admin: ticketId,status |
| POST | /api/saas/faq | Platform: optional id, question, answer, active |
| POST | /api/saas/provision | Hospital admin with entitlement: patientId,email,password |
| POST | /api/saas/release | Hospital admin with entitlement: patientId,kind,recordId |
| POST | /api/saas/unrelease | Hospital admin: patientId,kind,recordId |
| POST | /api/saas/revoke | Hospital admin: patientId |
| POST | /api/saas/patient/login | Patient credentials: email,password |
| POST | /api/saas/patient/password | Patient: currentPassword,password; revoke sessions |
| POST | /api/saas/patient/logout | Patient: empty object |
| GET | /api/saas/patient/overview | Patient's own account |
| POST | /api/saas/patient/record | Patient: releaseId; ownership + eligibility enforced |
| POST | /api/saas/patient/consent | Patient: emailAllowed,whatsappAllowed booleans |
| GET | /api/saas/communications | Hospital admin: own scheduled email rows |
| POST | /api/saas/communications | Hospital admin, entitlement: patientId,kind,scheduledAt ISO date |
| GET | /api/saas/analytics | Hospital admin: six UTC calendar months |
| POST | /api/saas/ai | Hospital admin, entitlement + explicit opt-in: kind operations/inventory |

Portal release kinds: prescription, laboratory, radiology, discharge. Email kinds: PORTAL_REMINDER, APPOINTMENT_REMINDER (both generic text). API routes and payloads are implementation references, not validated against a live server. Do not include patient details in support tickets.

Payment references: https://razorpay.com/docs/api/orders/ ; https://razorpay.com/docs/webhooks/validate-test/ ; https://razorpay.com/docs/webhooks/payments/ .
