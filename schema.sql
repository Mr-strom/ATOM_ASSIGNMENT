CREATE TYPE user_role AS ENUM ('EMPLOYEE', 'MANAGER', 'ADMIN');
CREATE TYPE goal_status AS ENUM ('DRAFT', 'SUBMITTED', 'APPROVED', 'LOCKED', 'REJECTED');
CREATE TYPE approval_status AS ENUM ('PENDING', 'APPROVED', 'REJECTED');
CREATE TYPE checkin_status AS ENUM ('Not Started', 'On Track', 'Completed');
CREATE TYPE quarter_code AS ENUM ('Q1', 'Q2', 'Q3', 'Q4');

CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    department VARCHAR(120) NOT NULL,
    role user_role NOT NULL,
    manager_id INTEGER REFERENCES users(id),
    hashed_password VARCHAR(255) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS goals (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    thrust_area VARCHAR(120) NOT NULL,
    target VARCHAR(120) NOT NULL,
    unit_of_measurement VARCHAR(50) NOT NULL,
    weightage NUMERIC(5,2) NOT NULL CHECK (weightage >= 10 AND weightage <= 100),
    status goal_status NOT NULL DEFAULT 'DRAFT',
    locked_at TIMESTAMPTZ,
    is_shared BOOLEAN NOT NULL DEFAULT FALSE,
    shared_source_goal_id INTEGER REFERENCES goals(id),
    title_target_readonly BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS goal_approvals (
    id SERIAL PRIMARY KEY,
    goal_id INTEGER NOT NULL REFERENCES goals(id) ON DELETE CASCADE,
    manager_id INTEGER NOT NULL REFERENCES users(id),
    status approval_status NOT NULL DEFAULT 'PENDING',
    comments TEXT,
    approved_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS checkins (
    id SERIAL PRIMARY KEY,
    goal_id INTEGER NOT NULL REFERENCES goals(id) ON DELETE CASCADE,
    user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    actual_achievement VARCHAR(120) NOT NULL,
    status checkin_status NOT NULL,
    quarter quarter_code NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (goal_id, quarter)
);

CREATE TABLE IF NOT EXISTS manager_checkins (
    id SERIAL PRIMARY KEY,
    checkin_id INTEGER NOT NULL REFERENCES checkins(id) ON DELETE CASCADE,
    manager_id INTEGER NOT NULL REFERENCES users(id),
    check_in_comment TEXT NOT NULL,
    conducted_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS audit_logs (
    id SERIAL PRIMARY KEY,
    entity_type VARCHAR(80) NOT NULL,
    entity_id INTEGER NOT NULL,
    action VARCHAR(120) NOT NULL,
    old_value JSONB,
    new_value JSONB,
    changed_by INTEGER NOT NULL REFERENCES users(id),
    changed_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS shared_goals (
    id SERIAL PRIMARY KEY,
    original_goal_id INTEGER NOT NULL REFERENCES goals(id) ON DELETE CASCADE,
    shared_to_user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    can_adjust_weightage BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (original_goal_id, shared_to_user_id)
);

CREATE TABLE IF NOT EXISTS escalation_rules (
    id SERIAL PRIMARY KEY,
    rule_name VARCHAR(120) NOT NULL,
    trigger_condition JSONB NOT NULL,
    escalation_chain JSONB NOT NULL,
    created_by INTEGER NOT NULL REFERENCES users(id),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_goals_user_id ON goals(user_id);
CREATE INDEX IF NOT EXISTS idx_goal_approvals_manager_id ON goal_approvals(manager_id);
CREATE INDEX IF NOT EXISTS idx_checkins_goal_id ON checkins(goal_id);
CREATE INDEX IF NOT EXISTS idx_audit_logs_entity ON audit_logs(entity_type, entity_id);
CREATE INDEX IF NOT EXISTS idx_audit_logs_changed_at ON audit_logs(changed_at);
