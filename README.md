# WorthIt — Know Your Worth

> AI-powered revenue protection, scope management, and project profitability platform for freelancers, agencies, and service-based businesses.

WorthIt is an agency-first revenue intelligence platform — not merely a quotation generator or freelancer management tool. It helps freelancers and agencies manage multiple clients, scope projects, generate quotations, track scope agreements, and protect billable revenue across their portfolio.

---

## 📖 Table of Contents

- [Features](#-features)
- [Technology Stack](#-technology-stack)
- [Repository Structure](#-repository-structure)
- [Setup Instructions](#-setup-instructions)
- [Environment & Secrets](#-environment--secrets)
- [Database](#-database)
- [Deployment](#-deployment)
- [Security](#-security)
- [License](#-license)

---

## ✨ Features

- **Workspace management** — Create and manage workspaces for agencies and independent professionals with default currency (INR) and ownership.
- **Client management** — Create, list, retrieve, update, archive, restore, and filter clients with full audit trails.
- **Activity logging** — Server-side audit log tracking workspace events, actor user IDs, event types, and entity references.
- **Project management** — Create, list, retrieve, update, archive, and restore projects linked to workspaces and clients, with monetary values in minor units, estimated costs/hours, status tracking, and currency.
- **Scope agreements** — Create, retrieve, update, and lock (baseline confirmation) scope agreements covering objectives, deliverables, included/excluded features, revision count, payment terms, and budget.
- **Quotations** — Create, list, retrieve, update status (approve/reject), and update quotation values, with original contract value, additional work value, and total value.
- **AI scope analysis** — Server-side analysis of client requests against project scope (included / additional / ambiguous) and quotation draft generation from analysis results.
- **Authentication** — Serverpod built-in email OTP authentication with JWT refresh (never expose API keys on the client).

---

## 🛠 Technology Stack

| Layer | Technology | Version |
|-------|-----------|---------|
| Frontend | Flutter Web | 3.50.3 |
| Language | Dart | 3.14.3 |
| Backend | Serverpod | 4.2.0 |
| Database | PostgreSQL | 17.12 |
| Client–server communication | Serverpod-generated client (`worthit_client`) | — |
| Version control | Git / GitHub | — |
| Deployment | Serverpod Cloud | — |
| AI integration | LLM API via secure server-side Serverpod endpoints | — |

---

## 🗂 Repository Structure

```
worthit/                            # Project root (3-package Serverpod workspace)
├── README.md
├── .gitignore
├── pubspec.yaml                    # Workspace definition
├── pubspec.lock
├── AGENTS.md
├── DEVELOPMENT_PROGRESS.md
├── HACKATHON_REQUIREMENTS.md
├── .github/workflows/              # CI: analyze, deploy, format, tests
├── worthit_server/                 # Dart backend (Serverpod)
│   ├── lib/src/models/*.spy.yaml   # Persistent data models
│   ├── lib/src/endpoints/*_endpoint.dart  # Backend endpoints
│   ├── lib/src/generated/          # Auto-generated server/client code
│   ├── config/*.yaml               # Environment configs (no secrets)
│   ├── migrations/                 # Database migrations (PostgreSQL)
│   ├── test/                       # Server integration tests
│   └── pubspec.yaml
├── worthit_client/                 # Auto-generated Serverpod client
│   ├── lib/src/protocol/           # Protocol records
│   └── pubspec.yaml
└── worthit_flutter/                # Flutter Web frontend
    ├── lib/                        # Screens, services, state, theme, widgets
    ├── assets/config.json          # API URL (localhost in dev)
    ├── pubspec.yaml
    └── test/                       # Flutter widget tests
```

> The `worthit_client` package and `worthit_server/lib/src/generated/` are rewritten by the Serverpod code generator. Edit `.spy.yaml` models, endpoints, or `lib/server.dart` instead — never edit generated code by hand.

---

## 🚀 Setup Instructions

### Prerequisites

- **Flutter SDK** 3.50.3
- **Dart SDK** 3.14.3
- **Serverpod CLI** 4.2.0
- **PostgreSQL** 17 (local development) — a database named `worthit` owned by `worthit_user`
- **Git**

### 1. Clone the repository

```bash
git clone https://github.com/drishti-sherwani26/worthit-ai.git
cd worthit-ai/worthit
```

### 2. Configure the database

Copy the development config and set your local PostgreSQL credentials:

```bash
# config/development.yaml is tracked and contains no password.
# The database password lives in config/passwords.yaml (gitignored).
```

Edit `worthit_server/config/development.yaml` to point at your local PostgreSQL instance (host `localhost`, port `5432`, database `worthit`, user `worthit_user`). The actual password must be placed in `worthit_server/config/passwords.yaml`, which is gitignored and must never be committed.

### 3. Install dependencies

From the workspace root:

```bash
dart pub get
```

Then in each package:

```bash
cd worthit_server && dart pub get
cd ../worthit_client && dart pub get
cd ../worthit_flutter && flutter pub get
```

### 4. Generate code

Regenerate the Serverpod client and server code from models and endpoints:

```bash
cd worthit_server
serverpod generate
```

### 5. Create and apply database migrations

```bash
serverpod create-migration
dart bin/main.dart --apply-migrations
```

Tests use an embedded PostgreSQL managed by Serverpod (`config/test.yaml` sets `database.dataPath`), so no Docker is required for `dart test`.

### 6. Run the server

```bash
cd worthit_server
serverpod runner start
```

### 7. Run the Flutter app

```bash
cd worthit_flutter
flutter run -d web-server --web-port 8082
```

The Flutter web app connects to `http://localhost:8080` (see `assets/config.json`). For production, point it at your deployed Serverpod Cloud URL.

### Testing

- Server: `dart test` (in `worthit_server`)
- Flutter: `flutter test` (in `worthit_flutter`)
- Analysis: `dart analyze` / `flutter analyze`

---

## 🔐 Environment & Secrets

The following must **never** be committed to Git and are covered by `.gitignore`:

- `.env` / `*.env`
- `secrets.*` / `.secrets/`
- `config/passwords.yaml` (database passwords)
- `config/firebase_service_account_key.json`
- `.serverpod/` (embedded PostgreSQL runtime artifacts)
- `**/sp_*.db*` (SQLite test databases)

Database connection details are in `config/*.yaml` (tracked, no passwords). Actual passwords belong in the gitignored `config/passwords.yaml`.

---

## 🐘 Database

Development uses a standalone PostgreSQL 17 service on `localhost:5432` (database `worthit`, user `worthit_user`). Migrations live in `worthit_server/migrations/` and are applied via `dart bin/main.dart --apply-migrations`. Test runs use an embedded PostgreSQL managed by Serverpod — no Docker required.

---

## ☁ Deployment

Deploy the backend to Serverpod Cloud:

- **Project ID:** `worthit-ai`
- **Proposed domain:** `https://worthit-ai.serverpod.space`
- **Cloud Dashboard:** https://console.serverpod.dev/project/worthit-ai/deployments

After deploying, update `worthit_flutter/assets/config.json` to point at the deployed Serverpod Cloud URL and test the live deployment.

---

## 🔒 Security

- Never hardcode or commit API keys, passwords, or `config/passwords.yaml` to GitHub.
- LLM API keys are used only via secure server-side Serverpod endpoints — never exposed in Flutter Web.
- Keep database credentials out of version control.

---

## 📄 License

This project was built for the **AI For All 2.0** hackathon.
