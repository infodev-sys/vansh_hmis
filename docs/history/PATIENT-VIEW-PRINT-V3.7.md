# V3.7 — Patient profile and hospital letterhead printing

Based on the provided reference: a clinic letterhead, teal rounded border, patient identity fields, vital sign lines, side service/follow-up area, spacious consultation area, subtle watermark, clinician signature/stamp space and hospital footer. The reference's exact clinic name, phone numbers and credentials are not copied. The real facility is derived from the selected patient's hospital and branch.

## Use
1. Sign in as a staff user authorized to read patients.
2. Open Patients from the dashboard. Each patient row has an eye icon (View patient) and printer icon (Print patient sheet / PDF). Recent registrations on the overview also link to the patient profile.
3. View the patient profile at `/dashboard/patients/<id>`. It displays demographics, hospital and branch details and the latest 25 permitted OPD visits, appointments, IPD admissions, prescription records and invoices. The clinical background is shown only with ClinicalNote read permission.
4. Use Print patient sheet / PDF for a blank consultation sheet populated with patient identification and facility information. Use Print visit beside a particular OPD visit to include its actual authorized vital signs, diagnosis and prescription data. No clinical values are invented; missing fields stay blank. No prescription is independently generated or signed. Visit copies are explicitly marked as requiring clinician review.
5. A separate print page opens at `/patient-print/<id>` (or `?visit=<visitId>`). Choose Print / Save PDF, select Save as PDF or a physical printer, A4 portrait, turn off browser headers/footers, and enable background graphics if desired. The app's toolbar is hidden in print. Long clinical text can require more than one page; check the preview before saving.

## Hospital details
Use existing Administration > Hospital and Branch records to maintain the hospital name, code, address, phone, email and branch name/address. The print sheet uses those records automatically, not the reference clinic's identity. It uses the branch address when available. The footer also includes hospital contact details.

Optional hospital-specific System Setting records (use the target hospital ID; latest row for a key wins):
- `print.logo`: `/images/your-hospital-logo.png` (copy a publicly shareable approved PNG/JPEG/WebP into `public/images/` first; filenames use letters, digits, dash or underscore). Otherwise a generic medical heart icon appears. Do not store patient images in this public directory.
- `print.hours`: actual opening hours.
- `print.services`: actual facility services, one per line (first 12 shown).
- `print.registration`: facility registration identifier (not a clinician's registration number).
- `print.footer`: verified custom footer text.

No external logos, fabricated doctor credentials, or example clinic phone numbers are used. The existing schema has no doctor qualification/registration or signed-prescription fields, so these are not invented. The doctor name and specialty come from the selected visit. Signature and stamp area remains unsigned.

## Privacy and compatibility
Both new server-rendered routes require staff session and Patient read permission. Hospital/branch scoping applies to patient queries and related records; OPD visit IDs are checked against the selected patient, hospital and branch. Clinical records also require the corresponding model permission. Both page views generate an AuditLog entry. Printing is via browser print, not a server PDF download endpoint. Do not expose the resulting PDF publicly.

No Prisma schema change, migration, dependency addition, or reseeding is required. Existing API and authentication code is unchanged. All prior modules and public sales pages are retained.

## Verification
41 offline tests pass (35 existing + 6 new), and all 54 JS/JSX source files parse. The new tests cover bounded IDs, tenant scope construction, safe logo paths, date/age formatting, source-level authorization checks and print CSS/actions. A mocked print HTML fixture was generated; Chromium PDF rendering failed to initialize in this environment and the alternate renderer timed out. The actual print pagination, live database queries, authentication, production build and clinical acceptance are unverified. Test with fictional data first. This is a development update, not a production clinical sign-off.
