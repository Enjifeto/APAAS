CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(30) UNIQUE NOT NULL
);

CREATE TABLE users (
    user_id BIGSERIAL PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    role_id INTEGER NOT NULL REFERENCES roles(role_id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE crops (
    crop_id SERIAL PRIMARY KEY,
    crop_name VARCHAR(80) UNIQUE NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE crop_cases (
    case_id BIGSERIAL PRIMARY KEY,
    farmer_id BIGINT NOT NULL REFERENCES users(user_id),
    crop_id INTEGER NOT NULL REFERENCES crops(crop_id),
    growth_stage VARCHAR(100),
    crop_age_days INTEGER CHECK (crop_age_days >= 0),
    description TEXT,
    case_status VARCHAR(30) NOT NULL DEFAULT 'submitted',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE symptoms (
    symptom_id SERIAL PRIMARY KEY,
    symptom_name VARCHAR(120) UNIQUE NOT NULL,
    description TEXT
);

CREATE TABLE case_observations (
    observation_id BIGSERIAL PRIMARY KEY,
    case_id BIGINT NOT NULL REFERENCES crop_cases(case_id),
    symptom_id INTEGER NOT NULL REFERENCES symptoms(symptom_id),
    observation_state VARCHAR(30) NOT NULL
        CHECK (
            observation_state IN (
                'observed',
                'absent',
                'unknown',
                'not_applicable'
            )
        ),
    UNIQUE (case_id, symptom_id)
);

CREATE TABLE problems (
    problem_id SERIAL PRIMARY KEY,
    problem_name VARCHAR(150) UNIQUE NOT NULL,
    description TEXT
);

CREATE TABLE agricultural_rules (
    rule_id SERIAL PRIMARY KEY,
    problem_id INTEGER NOT NULL REFERENCES problems(problem_id),
    rule_version INTEGER NOT NULL DEFAULT 1,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (problem_id, rule_version)
);

CREATE TABLE rule_conditions (
    condition_id SERIAL PRIMARY KEY,
    rule_id INTEGER NOT NULL REFERENCES agricultural_rules(rule_id),
    symptom_id INTEGER NOT NULL REFERENCES symptoms(symptom_id),
    weight INTEGER NOT NULL CHECK (weight >= 0),
    UNIQUE (rule_id, symptom_id)
);

CREATE TABLE recommendations (
    recommendation_id SERIAL PRIMARY KEY,
    problem_id INTEGER NOT NULL REFERENCES problems(problem_id),
    recommendation_text TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE analysis_results (
    analysis_id BIGSERIAL PRIMARY KEY,
    case_id BIGINT NOT NULL REFERENCES crop_cases(case_id),
    rule_id INTEGER REFERENCES agricultural_rules(rule_id),
    match_score NUMERIC(6,2),
    evidence_coverage NUMERIC(6,2),
    analysis_notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE expert_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    case_id BIGINT NOT NULL REFERENCES crop_cases(case_id),
    expert_id BIGINT NOT NULL REFERENCES users(user_id),
    review_notes TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT REFERENCES users(user_id),
    action VARCHAR(150) NOT NULL,
    details TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_cases_farmer
    ON crop_cases(farmer_id);

CREATE INDEX idx_cases_crop
    ON crop_cases(crop_id);

CREATE INDEX idx_observations_case
    ON case_observations(case_id);

CREATE INDEX idx_analysis_case
    ON analysis_results(case_id);