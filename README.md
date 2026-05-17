# AtomQuest

AtomQuest is a goal setting and quarterly tracking portal based on the PRD/TRD for Employees, Managers, and Admin/HR teams.

## Stack

- Frontend: React 18, Vite, TypeScript, Tailwind CSS, Zustand, React Query
- Backend: FastAPI, SQLAlchemy, Pydantic, JWT auth, bcrypt password hashing
- Database: PostgreSQL, with Supabase-ready schema
- Deployment targets: Vercel for frontend, Railway or Render for backend, Supabase for PostgreSQL

## Local Setup

1. Copy backend environment values:

```bash
cp backend/.env.example backend/.env
```

2. Start PostgreSQL and backend:

```bash
docker compose up --build
```

3. Install and run the frontend:

```bash
cd frontend
npm install
npm run dev
```

4. Open the app:

```text
http://localhost:5173
```

The frontend proxies `/api` and `/health` to `http://localhost:8000`.

## Health Check

```bash
curl http://localhost:8000/health
```

Expected response:

```json
{"status":"ok","service":"AtomQuest API"}
```

## Architecture

```mermaid
flowchart LR
    Employee[Employee Browser] --> Frontend[React + Vite Frontend]
    Manager[Manager Browser] --> Frontend
    Admin[Admin/HR Browser] --> Frontend
    Frontend --> API[FastAPI REST API]
    API --> Auth[JWT + RBAC]
    API --> DB[(PostgreSQL / Supabase)]
    API --> Audit[Audit Trail]
    API -. Phase 4 .-> Email[SendGrid]
    API -. Phase 4 .-> Teams[Microsoft Teams]
    API -. Phase 4 .-> Azure[Microsoft Entra ID]
```

## Phase 0 Scope

- Project folders are in place for `frontend/` and `backend/`.
- `schema.sql` includes TRD tables: `users`, `goals`, `goal_approvals`, `checkins`, `manager_checkins`, `audit_logs`, `shared_goals`, and `escalation_rules`.
- Backend exposes `/health` and `/api/auth/login`.
- Frontend is wired with React Query, Zustand, Tailwind, and Vite proxy config.
- Demo account details are tracked in `test_credentials.json`.

## Environment Variables

Backend:

- `DATABASE_URL`
- `SECRET_KEY`
- `ACCESS_TOKEN_EXPIRE_MINUTES`
- `CORS_ORIGINS`

Frontend:

- `VITE_API_URL`

Phase 4 integrations will add Azure, SendGrid, Teams, and scheduler-related variables once approved.
