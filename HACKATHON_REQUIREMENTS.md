# WorthIt. — Hackathon Requirements & Engineering Reference

**Tagline:** *Know your worth.*  
**Event:** AI For All 2.0  
**Submission Deadline:** 16 December 2026  

---

## 1. Product Identity

**WorthIt** is an AI-powered revenue protection, scope management, and project profitability platform designed for freelancers, agencies, and service-based businesses managing multiple clients simultaneously.  
It is an **agency-first revenue intelligence platform**, not merely a quotation generator or freelancer management tool.

---

## 2. Required Technology Stack

- **Frontend:** Flutter Web (`3.50.3`)
- **Language:** Dart (`3.14.3`)
- **Backend:** Serverpod `4.2.0` (do **not** replace with Node.js, Express, Firebase, Supabase, or any other backend)
- **Database:** PostgreSQL `17` (`17.12`, actual persistence — no mocked/hardcoded core workflows)
- **Client-Server Communication:** Serverpod-generated client (`worthit_client`)
- **Version Control:** Git (`2.54.0`) and GitHub
- **Deployment:** Serverpod Cloud
- **AI Integration:** LLM API via secure server-side Serverpod endpoints (never expose API keys in Flutter Web)

---

## 3. Official Serverpod Participant Guide Compliance

Reference: *Serverpod Participant Guide* (AI For All 2.0 organizers)

### Organizer Links
- **Serverpod Cloud (30-day free trial):** https://serverpod.dev/to/hackfusion-console
- **Quickstart:** https://serverpod.dev/to/hackfusion-quickstart

### Architecture & Workflow
Maintain the official 3-package Serverpod structure inside `worthit/`:
- `worthit_server` — Dart backend (`lib/src/models/*.spy.yaml`, `lib/src/endpoints/*_endpoint.dart`)
- `worthit_client` — Auto-generated Serverpod client
- `worthit_flutter` — Flutter Web frontend

Required development workflow:
1. Define persistent data models using `.spy.yaml` files in `worthit_server/lib/src/models/`.
2. Implement backend logic using endpoints in `worthit_server/lib/src/endpoints/`.
3. Run `serverpod generate` whenever models or endpoints change.
4. Generate (`serverpod create-migration`) and apply (`dart bin/main.dart --apply-migrations`) database migrations.
5. Connect Flutter to the backend exclusively through `worthit_client`.
6. Commit meaningful development milestones to Git/GitHub regularly (never commit `config/passwords.yaml`, `.env`, or API keys).
7. Deploy the working backend to Serverpod Cloud, update `worthit_flutter` to point to the deployed Serverpod Cloud URL, and test the live deployment before submission.

---

## 4. Local Environment & Documented Deviation

### Verified Local Toolchain
- **Flutter SDK:** `3.50.3` (`C:\Users\drish\flutter\bin`)
- **Dart SDK:** `3.14.3`
- **Serverpod CLI:** `4.2.0` (invoked via `C:\Users\drish\AppData\Local\Pub\Cache\bin\serverpod.bat` → `dart pub global run serverpod_cli:serverpod_cli %*` to run via `dart.exe` JIT without triggering Windows Smart App Control on `dartaotruntime.exe`)
- **Database:** Official standalone PostgreSQL `17.12` (`postgresql-x64-17` Windows service on `localhost:5432`, dedicated database `worthit` owned by `worthit_user`)
- **Browser:** Google Chrome `159.0.8154.59`

### Documented Deviation from Participant Guide
- **Participant Guide recommendation:** Docker Desktop (`docker compose up --build --detach`) for PostgreSQL and Redis.
- **Actual local setup:** Standalone official PostgreSQL `17.12` (EnterpriseDB / PostgreSQL Global Development Group) on `localhost:5432` without Redis (`--no-redis` template option), keeping Windows Security and Smart App Control enabled.
- **Reason:** Docker and WSL are not installed on this machine, and Windows Smart App Control blocked Serverpod's embedded PostgreSQL `initdb.exe` (`0xC0E90002` / Application Control policy block).
- **Serverpod Cloud compatibility:** Compatible — `worthit_server` uses standard PostgreSQL wire protocol (`package:postgres` via Serverpod) and `config/production.yaml` / Serverpod Cloud managed database provisioning in production. This local deviation affects only `config/development.yaml` (`database.port: 5432`, `database.user: worthit_user`, `dataPath` disabled). *Note: Do not assume organizers have explicitly approved deviations; this is documented for transparency.*

---

## 5. Serverpod Cloud Deployment Target

- **Project ID:** `worthit-ai`
- **Proposed Application Domain:** `https://worthit-ai.serverpod.space`
- **Cloud Dashboard:** https://console.serverpod.dev/project/worthit-ai/deployments
- **Plan:** Starter Free Trial (do **not** create another cloud project or activate a paid subscription)
- **Current Status:** Not yet deployed

---

## 6. Final Submission Checklist

Required by the shortlisting Google Form:
1. Project description
2. Technology stack used
3. GitHub repository URL
4. Live Serverpod Cloud link (`https://worthit-ai.serverpod.space`)

*(A localhost-only app, static frontend prototype, or mocked backend is not sufficient for final submission.)*

---

## 7. Security & Engineering Rules

- Keep Windows Security and Smart App Control enabled.
- Never hardcode or commit API keys, passwords, or `config/passwords.yaml` to GitHub.
- Verify all features through actual execution and testing before claiming completion.
- Avoid unnecessary dependencies and overengineering; prioritize reliable, working end-to-end functionality for the 16 December 2026 deadline.
