# Phase 2 API guide

Authenticate with the existing `/api/auth/login` cookie. All writes are JSON POST. Scope comes from authenticated user and referenced records. IDs are positive integers; monetary values are decimal strings. The workflow endpoint returns the created/updated record, or an HTTP 4xx error; transactions roll back on failure. Generic record directories use the existing `/api/<model-slug>`, `?q=...&page=1&limit=20`, `/api/reports/<model-slug>?format=xlsx|pdf&from=YYYY-MM-DD&to=YYYY-MM-DD`. Generic writes on workflow-only models return 403. Department overview endpoints: `/api/pharmacy`, `/api/laboratory`, `/api/radiology`, `/api/emr`, `/api/hr`, `/api/inventory`, `/api/accounts`, `/api/emergency` (GET with authorized counts). Aliases include medicines, employees, suppliers, purchases, warehouses, insurance, ot, assets, blood-bank and ehr.

| POST `/api/phase2/…` | Required fields (optional in parentheses) |
|---|---|
| pharmacy/receive | medicineId, batchNo, expiryDate, quantity, unitCost, sellingPrice |
| pharmacy/dispense | patientId, medicineId, quantity, (prescriptionId) |
| laboratory/order | patientId, doctorId, testId |
| laboratory/bill | id (order ID) |
| laboratory/collect | id (order ID) |
| laboratory/result | id, value, (abnormal boolean) |
| laboratory/approve | id, reportText; PATHOLOGIST only |
| radiology/order | patientId, doctorId, testId |
| radiology/bill | id |
| radiology/result | id, findings, impression |
| radiology/approve | id; RADIOLOGIST only |
| inventory/move | warehouseId, itemId, quantity, direction (IN/OUT), reason |
| inventory/transfer | fromWarehouseId, toWarehouseId, itemId, quantity |
| emr/record | patientId, doctorId, title, content, (id for revision), (icd10); linked clinician only |
| hr/attendance | employeeId, checkIn, (checkOut) ISO datetime |
| hr/draft-payroll | employeeId, period (YYYY-MM) |
| emergency/register | patientId, (doctorId), triage (RED/ORANGE/YELLOW/GREEN/BLUE), complaint |
| emergency/schedule-surgery | patientId, theatreId, surgeonId, startAt, endAt, procedure |

This API guide documents implemented source, not verified live endpoints. See PHASE2-REPORT.md for known restrictions.
