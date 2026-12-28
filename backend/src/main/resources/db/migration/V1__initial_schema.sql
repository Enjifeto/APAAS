-- Migrated from legacy PostgreSQL database/schema/initial_schema.sql to MySQL Server 8

CREATE TABLE roles (
    role_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(30) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE users (
    user_id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    role_id INT NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_users_role FOREIGN KEY (role_id) REFERENCES roles(role_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE crops (
    crop_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    crop_name VARCHAR(80) NOT NULL UNIQUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE crop_cases (
    case_id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    farmer_id BIGINT NOT NULL,
    crop_id INT NOT NULL,
    growth_stage VARCHAR(100),
    crop_age_days INT CHECK (crop_age_days >= 0),
    description TEXT,
    case_status VARCHAR(30) NOT NULL DEFAULT 'submitted',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_cases_farmer FOREIGN KEY (farmer_id) REFERENCES users(user_id),
    CONSTRAINT fk_cases_crop FOREIGN KEY (crop_id) REFERENCES crops(crop_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE symptoms (
    symptom_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    symptom_name VARCHAR(120) NOT NULL UNIQUE,
    description TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE case_observations (
    observation_id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    case_id BIGINT NOT NULL,
    symptom_id INT NOT NULL,
    observation_state VARCHAR(30) NOT NULL
        CHECK (observation_state IN ('observed', 'absent', 'unknown', 'not_applicable')),
    CONSTRAINT uq_case_symptom UNIQUE (case_id, symptom_id),
    CONSTRAINT fk_observations_case FOREIGN KEY (case_id) REFERENCES crop_cases(case_id),
    CONSTRAINT fk_observations_symptom FOREIGN KEY (symptom_id) REFERENCES symptoms(symptom_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE problems (
    problem_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    problem_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE agricultural_rules (
    rule_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    problem_id INT NOT NULL,
    rule_version INT NOT NULL DEFAULT 1,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_problem_version UNIQUE (problem_id, rule_version),
    CONSTRAINT fk_rules_problem FOREIGN KEY (problem_id) REFERENCES problems(problem_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE rule_conditions (
    condition_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    rule_id INT NOT NULL,
    symptom_id INT NOT NULL,
    weight INT NOT NULL CHECK (weight >= 0),
    CONSTRAINT uq_rule_symptom UNIQUE (rule_id, symptom_id),
    CONSTRAINT fk_conditions_rule FOREIGN KEY (rule_id) REFERENCES agricultural_rules(rule_id),
    CONSTRAINT fk_conditions_symptom FOREIGN KEY (symptom_id) REFERENCES symptoms(symptom_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE recommendations (
    recommendation_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    problem_id INT NOT NULL,
    recommendation_text TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_recommendations_problem FOREIGN KEY (problem_id) REFERENCES problems(problem_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE analysis_results (
    analysis_id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    case_id BIGINT NOT NULL,
    rule_id INT,
    match_score DECIMAL(6,2),
    evidence_coverage DECIMAL(6,2),
    analysis_notes TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_analysis_case FOREIGN KEY (case_id) REFERENCES crop_cases(case_id),
    CONSTRAINT fk_analysis_rule FOREIGN KEY (rule_id) REFERENCES agricultural_rules(rule_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE expert_reviews (
    review_id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    case_id BIGINT NOT NULL,
    expert_id BIGINT NOT NULL,
    review_notes TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_reviews_case FOREIGN KEY (case_id) REFERENCES crop_cases(case_id),
    CONSTRAINT fk_reviews_expert FOREIGN KEY (expert_id) REFERENCES users(user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE audit_logs (
    log_id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT,
    action VARCHAR(150) NOT NULL,
    details TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_audit_user FOREIGN KEY (user_id) REFERENCES users(user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_cases_farmer ON crop_cases(farmer_id);
CREATE INDEX idx_cases_crop ON crop_cases(crop_id);
CREATE INDEX idx_observations_case ON case_observations(case_id);
CREATE INDEX idx_analysis_case ON analysis_results(case_id);
