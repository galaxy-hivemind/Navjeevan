<div align="center">

<img src="./public/logo-full.png" alt="Navjeevan — Care Today. Healthier Tomorrow." width="620" />

<br />

### A quiet, capable assistant for the people who look after mothers.

Navjeevan turns a clinic's paper registers, scattered scans and memory-based follow-ups
into one calm, searchable, multilingual workspace — from the first booking visit
to the baby's six-week check.

<br />

![Next.js](https://img.shields.io/badge/Next.js-16-000000?logo=nextdotjs&logoColor=white)
![React](https://img.shields.io/badge/React-19-61DAFB?logo=react&logoColor=black)
![TypeScript](https://img.shields.io/badge/TypeScript-5-3178C6?logo=typescript&logoColor=white)
![Tailwind](https://img.shields.io/badge/Tailwind-4-06B6D4?logo=tailwindcss&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-Postgres%20%2B%20Auth-3FCF8E?logo=supabase&logoColor=white)
![PWA](https://img.shields.io/badge/PWA-offline%20ready-5A0FC8?logo=pwa&logoColor=white)
![Languages](https://img.shields.io/badge/UI-English%20%C2%B7%20%E0%A4%B9%E0%A4%BF%E0%A4%A8%E0%A5%8D%E0%A4%A6%E0%A5%80%20%C2%B7%20%E0%A4%AE%E0%A4%B0%E0%A4%BE%E0%A4%A0%E0%A5%80-8B5CF6)
![Tests](https://img.shields.io/badge/unit%20tests-500%20passing-2EA44F)

**[Live demo](https://navjeevan-three.vercel.app)** &nbsp;·&nbsp; **[What it does](#-what-it-does)** &nbsp;·&nbsp; **[Run it](#-run-it-locally)** &nbsp;·&nbsp; **[Deploy it](#-deploy-it)** &nbsp;·&nbsp; **[How it is built](#-how-it-is-built)**

</div>

---

## ✨ The idea

A busy obstetric clinic in India runs on handwritten registers, photocopied lab reports and a doctor's
memory of *who was supposed to come back last week*. Mothers slip through the gaps — not from neglect, but
because nothing in the room is built to notice a missed visit.

Navjeevan is built to notice.

You enter a mother's last menstrual period once. From that single date the app lays out her entire
antenatal journey, watches the calendar on her behalf, and each morning shows the clinic exactly who needs
a call, who is drifting away, and who needs a closer look. When the baby arrives, the same care continues
for both of them through the first six weeks.

> **Assistive, never authoritative.** Every flag, score and suggestion in Navjeevan is a prompt for a
> clinician's judgement — not a diagnosis. See [A note on clinical use](#-a-note-on-clinical-use).

---

## 🌸 What it does

### 🗓️ A morning that plans itself

The **Today** screen is the clinic's front door.

- A **week strip** shows how many mothers are due on each coming day, one tap away from that day's list.
- The **worklist** ranks patients by what needs attention — overdue, at risk, due today — with filters to
  slice it any way you like.
- **Clinic overview** cards summarise ANC compliance, contact success, active cohort by trimester and
  deliveries this month.
- **Expected deliveries** and **postnatal visits due** are surfaced so nothing near term is forgotten.
- **Quick actions** to register a patient, open the call queue, or record a delivery.
- A **command palette** (press <kbd>⌘</kbd>/<kbd>Ctrl</kbd> + <kbd>K</kbd>) finds any patient by name, phone or clinic number.

### 🤰 The antenatal journey, automated

| | |
|---|---|
| **Register once** | Enter the LMP and the full schedule — booking labs, dating and NT scans, the anomaly scan, Td and Tdap, OGTT, Anti-D for Rh-negative mothers, growth scans — is generated with a due window for every item. |
| **Correct without fear** | Got the LMP or Rh status wrong? Correct it and the schedule is recalculated and reconciled against what already exists — dates shift, items that no longer apply are dropped, nothing is wiped. |
| **Visit by visit** | Record vitals, findings and notes in a split-screen workspace beside the mother's history. Trend charts plot blood pressure, haemoglobin and foetal heart rate over time. |
| **Intake questionnaire** | A structured obstetric history aligned with MoHFW high-risk criteria — previous caesareans, multiple pregnancy, chronic conditions, HIV / syphilis / Hep B status, height and booking weight — that feeds risk flags automatically. |
| **Clinical flags** | Rule-based prompts for raised blood pressure, anaemia, abnormal foetal heart rate, maternal age, Rh status and more, graded *critical · warning · info*. |
| **Follow-up risk** | Every mother is quietly scored **on track → at risk → lost to follow-up** from overdue critical events and recent unanswered calls. The thresholds are yours to tune. |
| **Delivery & closure** | Record the delivery outcome — or close a pregnancy for any other reason — and the mother moves on gracefully. |

### 👶 After the birth: mother and baby together

Navjeevan keeps going for the first **42 days**.

- Up to **three babies** per delivery, each with birth weight, sex, gestational age and NICU flag.
- Joint **postnatal checks** on day 3, 7, 14 and 42 — mother and every baby seen in one visit.
- **Birth-dose vaccines** per baby under India's UIP — Hepatitis B, OPV-0 and BCG — marked done when given or
  noted as given elsewhere.
- Visits that have been superseded are marked *missed* rather than nagging forever.
- A printable **postnatal summary** for the mother's file. Full contract in [`docs/POSTNATAL.md`](docs/POSTNATAL.md).

### 📞 A call queue that closes the loop

- Everyone who needs contact, in one list, filterable by overdue / at risk / lost.
- **One-tap WhatsApp or phone** links with a message already written in the mother's language.
- Log every attempt — reached, no answer, wrong number, rescheduled — so risk scoring stays honest.
- Log in **batches** after a round of calls.
- **Per-clinic message templates** that the clinic can rewrite.
- A built-in **WhatsApp bot simulator** to see exactly how the automated replies behave before going live.

### 📄 Documents that read themselves

Photograph a lab report or scan an old register page and Navjeevan:

1. **Reads it** — handwriting through Sarvam Document AI when configured, falling back to on-device
   Tesseract OCR; PDFs with a text layer are read directly.
2. **Keeps the original** — your colour scan is the clinical record; the enhanced copy used for OCR is never stored.
3. **Extracts the values** it finds (haemoglobin, glucose, thyroid and so on) so they can be reviewed.
4. **Assigns** the document to a patient and makes the full text **searchable** across the clinic.

The **OPD register** view turns a day's paper register into rows you can search instead of squint at.

### 🎙️ Voice, in the languages mothers actually speak

- **Voice-to-vitals** — dictate readings in English, Hindi, Marathi or Hinglish and watch them fill the visit form.
- **Consultation scribe** — record the consultation, transcribe it with Sarvam, then summarise with Gemini.
  The summary model **never sees the raw transcript**: names, phone numbers, Aadhaar-style digit runs and
  place words are stripped on the server first.
- **Voice counselling** — generates a counselling script for the mother in Hindi, Marathi, Gujarati or English,
  from her own record. The doctor can send her a **signed, expiring listen link** — no login needed for her.
- **Nutrition & diet guide** — trimester-aware guidance ready to share on WhatsApp.

### 🪪 Cards, QR codes and reports

- A printable **mother-and-child health card** with a QR code.
- A **reception scanner** (`/scan`) that opens a record from the camera, an uploaded image or a typed ID.
- A **one-page patient report** formatted for print — the document a referral hospital actually wants to receive.

### ⚙️ Settings that respect how each clinic works

Clinic details · the antenatal schedule template (add, remove, retime items) · risk thresholds ·
message templates · doctor profile and qualifications · **staff invitations by email** (doctors invite,
staff set their own password) · a recorded **clinical sign-off** of the protocol defaults.

### 🌍 Three languages, end to end

The entire interface — landing page to print reports — is available in **English, हिन्दी and मराठी**,
switchable any time. Catalogues are type-checked for key parity, so a missing translation is a build error,
not a blank space. Details in [`docs/I18N.md`](docs/I18N.md).

### 📶 Built for patchy connectivity

Navjeevan installs as an app on a phone or desktop and keeps working when the signal does not:

- Visits and call logs recorded offline are **queued on the device** and replayed when the connection returns,
  with retry and discard controls for anything that fails.
- Every queued write carries an **idempotency key**, so a retry can never create a duplicate.
- Previously opened pages stay cached, and a friendly offline page covers the rest.

---

## 🔐 Safe by design

| | |
|---|---|
| **Row-level security everywhere** | Every table is scoped to the signed-in user's clinic inside Postgres itself — not just in application code. Doctor-only operations are checked again at the database. |
| **Minimal use of privileged access** | The service-role key is confined to three server-side jobs: the WhatsApp webhook, the public listen page, and staff invitations. |
| **Signed, expiring links** | Mother-facing listen links are HMAC-signed, valid for 14 days, and served with `no-referrer`, `noindex` and `no-store`. |
| **Verified webhook** | WhatsApp callbacks must carry a valid `X-Hub-Signature-256`, compared in constant time. |
| **De-identified AI** | Names and identifiers are scrubbed before any transcript reaches a language model. |
| **Fails closed** | Missing configuration returns an error — never an open door. Demo access is opt-in and off by default. |

Full threat notes and known caveats live in [`docs/SECURITY.md`](docs/SECURITY.md).

---

## 🧱 How it is built

```mermaid
flowchart LR
    subgraph Device["📱 Phone / Desktop (PWA)"]
        UI["React 19 UI<br/>Hindi · Marathi · English"]
        SW["Service worker<br/>Serwist"]
        Q[("Offline queue<br/>IndexedDB")]
        OCRL["Tesseract OCR<br/>on-device"]
    end

    subgraph Vercel["▲ Vercel · Mumbai"]
        NX["Next.js 16<br/>Server Components + Actions"]
        API["API routes<br/>ocr · voice-vitals · consultations · whatsapp"]
    end

    subgraph Supabase["🟢 Supabase"]
        AUTH["Auth<br/>email · Google"]
        DB[("Postgres + RLS")]
        ST[("Storage<br/>clinic-scoped")]
    end

    subgraph Partners["External services"]
        SAR["Sarvam<br/>speech + document AI"]
        GEM["Gemini<br/>summaries"]
        WA["WhatsApp<br/>Cloud API"]
    end

    UI <--> SW
    UI --> Q
    UI --> OCRL
    UI <--> NX
    Q -. "replays when online" .-> NX
    NX <--> AUTH
    NX <--> DB
    NX <--> ST
    NX --> API
    API --> SAR
    API --> GEM
    WA <--> API
```

### The stack

| Layer | Choice |
|---|---|
| Framework | **Next.js 16** (App Router, Server Components, Server Actions, webpack build) with **React 19** |
| Language | **TypeScript 5**, validated at the edges with **Zod 4** |
| Styling | **Tailwind CSS 4** on a custom plum-and-cream design system in [`design-system/`](design-system) |
| Data | **Supabase** — Postgres with row-level security, Auth, and Storage |
| Forms | React Hook Form |
| Offline | **Serwist** service worker + an IndexedDB write queue |
| Documents | Tesseract.js, PDF.js, Sarvam Document AI |
| Scanning & cards | html5-qrcode, qrcode |
| Dates | date-fns / date-fns-tz, with IST-aware "today" computed in the database |
| Icons | Phosphor |
| Quality | Vitest, Testing Library, Playwright, ESLint |

### The map

```text
app/
├─ (app)/        signed-in product: today · patients · calls · documents · opd · scan · settings
├─ (auth)/       login · signup · onboarding · password recovery
├─ api/          ocr · voice-vitals · consultations/upload · whatsapp/webhook
├─ auth/         OAuth callback · staff-invite acceptance
├─ listen/       public, token-signed counselling page for mothers
└─ offline/      fallback page for the service worker
components/      UI, grouped by feature (today · postnatal · settings · auth · charts · marketing)
lib/             domain logic — pregnancy maths, risk, clinical flags, protocols, postnatal, OCR,
                 consultation scribe, de-identification, WhatsApp bot, offline queue, i18n catalogues
supabase/        migrations (schema, RLS, views, functions) and the staff-invite email template
design-system/   tokens and Tailwind theme
e2e/             Playwright specs
docs/            I18N · POSTNATAL · SECURITY · analysis notes
```

---

## 🚀 Run it locally

**You need** Node.js 20+, npm, and a free [Supabase](https://supabase.com) project — or skip Supabase
entirely and use the offline demo below.

### Fastest path — the offline demo

No accounts, no keys. Everything runs on built-in fake data.

```bash
git clone https://github.com/galaxy-hivemind/Navjeevan.git
cd Navjeevan
npm ci
DEMO_MODE=1 npm run dev
```

Open <http://localhost:3000> and press **Try the demo**. Edits are saved to a local, git-ignored file.

### The real thing — with Supabase

1. **Create a Supabase project**, then copy its URL, anon/publishable key and service-role/secret key from
   *Project Settings → API*.
2. **Configure the environment**

   ```bash
   cp .env.example .env.local
   ```

   Fill in the values below, and generate the link secret with `openssl rand -base64 32`.

3. **Create the database**

   ```bash
   npx supabase login
   npx supabase link --project-ref <your-project-ref>
   npx supabase db push --remote
   ```

4. **Add sample data** *(optional)* — a demo clinic with a doctor and 40 synthetic patients:

   ```bash
   npm run db:seed
   ```

5. **Start**

   ```bash
   npm run dev
   ```

### Environment variables

| Variable | Needed for | Notes |
|---|---|---|
| `NEXT_PUBLIC_SUPABASE_URL` | everything | Without it (or the key below) the app answers 503 |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | everything | Safe for the browser; RLS does the guarding |
| `SUPABASE_SERVICE_ROLE_KEY` | webhook, listen page, staff invites | **Server only.** Never expose it |
| `NEXT_PUBLIC_SITE_URL` | auth redirects, links sent to mothers | Your deployed origin |
| `LISTEN_LINK_SECRET` | mother-facing listen links | Rotating it invalidates every link already sent |
| `WHATSAPP_VERIFY_TOKEN`, `WHATSAPP_APP_SECRET` | WhatsApp webhook | Optional feature |
| `WHATSAPP_API_TOKEN`, `WHATSAPP_PHONE_NUMBER_ID` | sending bot replies | Optional; without them the bot only records outcomes |
| `SARVAM_API_KEY` | speech-to-text, handwriting OCR | Optional; OCR falls back to on-device Tesseract |
| `GEMINI_API_KEY` | consultation summaries | Optional |
| `DEMO_MODE` | offline fake-data demo | `1` to enable. **Never in production** |
| `SHOW_DEMO_LOGIN` | one-click demo button on a real deployment | `1` to enable; signs in as the seeded demo doctor |

### Everyday commands

| Command | Does |
|---|---|
| `npm run dev` | Development server |
| `npm run build` · `npm start` | Production build and server |
| `npm test` · `npm run test:watch` | Unit tests |
| `npm run test:e2e` | Playwright end-to-end tests ([setup notes](e2e/README.md)) |
| `npm run lint` · `npm run typecheck` | Static checks |
| `npm run db:validate` | Parse every migration with the real Postgres parser |
| `npm run db:seed` | Seed the demo clinic |
| `npm run smoke:keys` | Read-only check that your API keys work |

---

## ☁️ Deploy it

Navjeevan is made for [Vercel](https://vercel.com); `vercel.json` already pins the Mumbai region.

1. **Apply migrations first** — `npx supabase db push --remote`. Ship the database before the code that needs it.
2. **Import the repository** at vercel.com/new. Next.js is detected automatically.
3. **Add the environment variables** above (production scope). Set `NEXT_PUBLIC_SITE_URL` to the deployed address.
4. **Tell Supabase where you live** — in *Authentication → URL Configuration* set the **Site URL** to your
   address and add `https://<your-domain>/**` and `https://<your-domain>/auth/staff-invite` as **Redirect URLs**.
5. **Optional extras**
   - **Google sign-in** — enable the provider in Supabase; in Google Cloud, set the authorised redirect URI to
     `https://<project-ref>.supabase.co/auth/v1/callback`.
   - **Staff invitation emails** — configure custom SMTP in Supabase and paste
     [`supabase/templates/staff-invite.html`](supabase/templates/staff-invite.html) as the *Invite user* template.
   - **WhatsApp** — in Meta's console, point the webhook at `https://<your-domain>/api/whatsapp/webhook`, use your
     verify token, and subscribe to `messages`.

> 💡 Newer Supabase projects no longer grant API roles access to new tables automatically.
> The migration `20261129000000_grant_table_privileges.sql` handles this; row-level security still decides which rows anyone can see.

---

## 🧪 Quality

- **500 unit tests** across 34 files cover the clinical rules, schedule maths, risk scoring, postnatal windows,
  de-identification, signed links, the offline queue and the WhatsApp bot.
- **12 Playwright specs** walk real journeys: signing in, registering a patient, recording visits, the call queue,
  documents, printing, voice features and API guards.
- Accessible by default: WCAG AA colour contrast and 44-pixel touch targets.
- Migrations are parsed by the genuine Postgres parser (`npm run db:validate`).

---

## 🩺 A note on clinical use

Navjeevan supports — and does not replace — clinical judgement.

- Flags and risk levels are **assistive prompts**, using common WHO, FOGSI and MoHFW thresholds.
- The default schedule windows and follow-up thresholds still need **sign-off from your clinical lead**; the app
  records that sign-off once it is given.
- Hindi and Marathi wording has **not yet been reviewed by clinicians or native-speaker reviewers**. Do that before
  patient-facing use.
- De-identification of consultation transcripts matches names in the record, not every name a patient might
  mention. Add a stronger multilingual pass before running it on real patients.
- Proactive outbound WhatsApp reminders require Meta Business verification; until then staff send messages with the one-tap link.

---

## 📚 Further reading

| Document | About |
|---|---|
| [`docs/POSTNATAL.md`](docs/POSTNATAL.md) | The postnatal module's contract — schedule, statuses, tables |
| [`docs/I18N.md`](docs/I18N.md) · [glossary](lib/i18n/GLOSSARY.md) | How translations work and the agreed terminology |
| [`docs/SECURITY.md`](docs/SECURITY.md) | Threat model, what is stored on-device, known caveats |
| [`e2e/README.md`](e2e/README.md) | Running the end-to-end suite |

<div align="center">

<br />

*Care today. Healthier tomorrow.*

</div>
