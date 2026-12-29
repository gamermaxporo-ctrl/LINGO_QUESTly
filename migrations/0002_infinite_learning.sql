-- =========================================================
-- LINGO QUESTly | K1
-- INFINITE LEARNING ENGINE
-- Migration: 0002
-- Target Version: 5.0.0.0.0
-- Database: Cloudflare D1 / SQLite
--
-- Additive migration.
-- Preserves existing users and learning progress.
-- Does not recreate Migration 0001 tables.
-- =========================================================


-- =========================================================
-- 1. LEARNING SKILLS
-- =========================================================

CREATE TABLE learning_skills (
    id TEXT PRIMARY KEY,
    code TEXT NOT NULL UNIQUE,
    title TEXT NOT NULL,
    description TEXT,
    minimum_branches INTEGER NOT NULL DEFAULT 100
        CHECK (minimum_branches >= 100),
    display_order INTEGER NOT NULL UNIQUE
        CHECK (display_order > 0),
    is_active INTEGER NOT NULL DEFAULT 1
        CHECK (is_active IN (0, 1)),
    created_at INTEGER NOT NULL DEFAULT (unixepoch()),
    updated_at INTEGER NOT NULL DEFAULT (unixepoch())
);

INSERT INTO learning_skills
(id, code, title, description, display_order)
VALUES
('skill_grammar', 'GRAMMAR', 'Grammar',
 'English grammar and structure', 1),
('skill_speaking', 'SPEAKING', 'Speaking',
 'English speaking and pronunciation', 2),
('skill_listening', 'LISTENING', 'Listening',
 'English listening comprehension', 3),
('skill_free', 'FREE_LEARNING', 'Free Learning',
 'Flexible English learning', 4);

CREATE TABLE learning_skill_categories (
    skill_id TEXT NOT NULL
        REFERENCES learning_skills(id) ON DELETE RESTRICT,
    category_id TEXT NOT NULL
        REFERENCES learning_categories(id) ON DELETE RESTRICT,
    PRIMARY KEY (skill_id, category_id)
);

-- Category mappings will be inserted after verifying
-- the actual category records in Migration 0001.

-- =========================================================
-- 2. INDEPENDENT SKILL PROGRESS
-- =========================================================

CREATE TABLE learning_skill_progress (
    user_id TEXT NOT NULL
        REFERENCES users(id) ON DELETE RESTRICT,
    skill_id TEXT NOT NULL
        REFERENCES learning_skills(id) ON DELETE RESTRICT,

    language_level TEXT NOT NULL DEFAULT 'A1',
    sub_level TEXT,

    mastery_score REAL NOT NULL DEFAULT 0
        CHECK (mastery_score BETWEEN 0 AND 100),

    experience_points INTEGER NOT NULL DEFAULT 0
        CHECK (experience_points >= 0),

    completed_branches INTEGER NOT NULL DEFAULT 0
        CHECK (completed_branches >= 0),

    total_attempts INTEGER NOT NULL DEFAULT 0
        CHECK (total_attempts >= 0),

    last_activity_at INTEGER,
    updated_at INTEGER NOT NULL DEFAULT (unixepoch()),

    PRIMARY KEY (user_id, skill_id)
);

CREATE TABLE learning_overall_progress (
    user_id TEXT PRIMARY KEY
        REFERENCES users(id) ON DELETE RESTRICT,

    overall_level TEXT NOT NULL DEFAULT 'A1',

    overall_mastery REAL NOT NULL DEFAULT 0
        CHECK (overall_mastery BETWEEN 0 AND 100),

    assessment_count INTEGER NOT NULL DEFAULT 0
        CHECK (assessment_count >= 0),

    last_assessment_at INTEGER,
    updated_at INTEGER NOT NULL DEFAULT (unixepoch())
);

CREATE TABLE learning_user_knowledge (
    id TEXT PRIMARY KEY,

    user_id TEXT NOT NULL
        REFERENCES users(id) ON DELETE RESTRICT,

    skill_id TEXT NOT NULL
        REFERENCES learning_skills(id) ON DELETE RESTRICT,

    branch_id TEXT
        REFERENCES learning_branches(id) ON DELETE RESTRICT,

    knowledge_key TEXT NOT NULL,

    mastery_score REAL NOT NULL DEFAULT 0
        CHECK (mastery_score BETWEEN 0 AND 100),

    confidence REAL NOT NULL DEFAULT 0
        CHECK (confidence BETWEEN 0 AND 1),

    last_reviewed_at INTEGER,
    next_review_at INTEGER,
    updated_at INTEGER NOT NULL DEFAULT (unixepoch()),

    UNIQUE (user_id, skill_id, knowledge_key)
);

-- =========================================================
-- 3. PERSONAL LEARNING PLANS
-- =========================================================

CREATE TABLE learning_plans (
    id TEXT PRIMARY KEY,

    user_id TEXT NOT NULL
        REFERENCES users(id) ON DELETE RESTRICT,

    title TEXT NOT NULL,

    plan_type TEXT NOT NULL DEFAULT 'adaptive'
        CHECK (plan_type IN (
            'adaptive',
            'manual',
            'assessment_based'
        )),

    status TEXT NOT NULL DEFAULT 'active'
        CHECK (status IN (
            'active',
            'paused',
            'completed',
            'cancelled'
        )),

    target_level TEXT,

    daily_goal_minutes INTEGER NOT NULL DEFAULT 20
        CHECK (daily_goal_minutes > 0),

    started_at INTEGER NOT NULL DEFAULT (unixepoch()),
    completed_at INTEGER,
    created_at INTEGER NOT NULL DEFAULT (unixepoch()),

    CHECK (
        completed_at IS NULL OR completed_at >= started_at
    )
);

CREATE TABLE learning_plan_items (
    id TEXT PRIMARY KEY,

    plan_id TEXT NOT NULL
        REFERENCES learning_plans(id) ON DELETE RESTRICT,

    skill_id TEXT NOT NULL
        REFERENCES learning_skills(id) ON DELETE RESTRICT,

    branch_id TEXT
        REFERENCES learning_branches(id) ON DELETE RESTRICT,

    sequence_number INTEGER NOT NULL
        CHECK (sequence_number > 0),

    status TEXT NOT NULL DEFAULT 'locked'
        CHECK (status IN (
            'locked',
            'available',
            'in_progress',
            'completed',
            'skipped'
        )),

    scheduled_at INTEGER,
    completed_at INTEGER,

    UNIQUE (plan_id, sequence_number),
    UNIQUE (plan_id, branch_id),

    CHECK (
        completed_at IS NULL OR status = 'completed'
    )
);

CREATE TABLE learning_plan_history (
    id TEXT PRIMARY KEY,

    plan_id TEXT NOT NULL
        REFERENCES learning_plans(id) ON DELETE RESTRICT,

    user_id TEXT NOT NULL
        REFERENCES users(id) ON DELETE RESTRICT,

    action_type TEXT NOT NULL,

    details TEXT NOT NULL DEFAULT '{}',

    created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- =========================================================
-- 4. ASSESSMENT SYSTEM
-- =========================================================

CREATE TABLE learning_assessments (
    id TEXT PRIMARY KEY,

    user_id TEXT NOT NULL
        REFERENCES users(id) ON DELETE RESTRICT,

    skill_id TEXT
        REFERENCES learning_skills(id) ON DELETE RESTRICT,

    assessment_type TEXT NOT NULL
        CHECK (assessment_type IN (
            'placement',
            'skill',
            'branch',
            'comprehensive',
            'adaptive'
        )),

    status TEXT NOT NULL DEFAULT 'pending'
        CHECK (status IN (
            'pending',
            'in_progress',
            'completed',
            'cancelled'
        )),

    score REAL
        CHECK (score IS NULL OR score BETWEEN 0 AND 100),

    level_result TEXT,

    total_questions INTEGER NOT NULL DEFAULT 0
        CHECK (total_questions >= 0),

    correct_answers INTEGER NOT NULL DEFAULT 0
        CHECK (
            correct_answers >= 0
            AND correct_answers <= total_questions
        ),

    started_at INTEGER,
    completed_at INTEGER,
    created_at INTEGER NOT NULL DEFAULT (unixepoch()),

    CHECK (
        completed_at IS NULL
        OR started_at IS NULL
        OR completed_at >= started_at
    )
);

CREATE TABLE learning_assessment_answers (
    id TEXT PRIMARY KEY,

    assessment_id TEXT NOT NULL
        REFERENCES learning_assessments(id) ON DELETE RESTRICT,

    question_id TEXT NOT NULL
        REFERENCES learning_questions(id) ON DELETE RESTRICT,

    answer_payload TEXT NOT NULL,

    is_correct INTEGER
        CHECK (is_correct IN (0, 1)),

    response_time_ms INTEGER
        CHECK (
            response_time_ms IS NULL
            OR response_time_ms >= 0
        ),

    answered_at INTEGER NOT NULL DEFAULT (unixepoch()),

    UNIQUE (assessment_id, question_id)
);

-- =========================================================
-- 5. VERIFIED CONTENT SOURCES
-- Created before templates and registry because they
-- reference this table through foreign keys.
-- =========================================================

CREATE TABLE learning_content_sources (
    id TEXT PRIMARY KEY,

    title TEXT NOT NULL,

    source_type TEXT NOT NULL,

    source_reference TEXT,

    license_type TEXT,

    attribution TEXT,

    reliability_score REAL NOT NULL DEFAULT 0
        CHECK (reliability_score BETWEEN 0 AND 100),

    validation_status TEXT NOT NULL DEFAULT 'pending'
        CHECK (validation_status IN (
            'pending',
            'approved',
            'rejected'
        )),

    created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- =========================================================
-- 6. EXERCISE TEMPLATES
-- =========================================================

CREATE TABLE learning_exercise_templates (
    id TEXT PRIMARY KEY,

    skill_id TEXT NOT NULL
        REFERENCES learning_skills(id) ON DELETE RESTRICT,

    branch_id TEXT
        REFERENCES learning_branches(id) ON DELETE RESTRICT,

    exercise_type TEXT NOT NULL,

    difficulty INTEGER NOT NULL DEFAULT 1
        CHECK (difficulty BETWEEN 1 AND 10),

    template_data TEXT NOT NULL,

    validation_status TEXT NOT NULL DEFAULT 'draft'
        CHECK (validation_status IN (
            'draft',
            'validated',
            'rejected',
            'archived'
        )),

    source_id TEXT
        REFERENCES learning_content_sources(id) ON DELETE RESTRICT,

    created_at INTEGER NOT NULL DEFAULT (unixepoch()),
    updated_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- =========================================================
-- 7. QUESTION REGISTRY
-- Reuses existing learning_questions.
-- Fingerprints must be generated and checked server-side.
-- =========================================================

CREATE TABLE learning_question_registry (
    question_id TEXT PRIMARY KEY
        REFERENCES learning_questions(id) ON DELETE RESTRICT,

    skill_id TEXT NOT NULL
        REFERENCES learning_skills(id) ON DELETE RESTRICT,

    fingerprint TEXT UNIQUE,

    semantic_fingerprint TEXT UNIQUE,

    validation_status TEXT NOT NULL DEFAULT 'pending'
        CHECK (validation_status IN (
            'pending',
            'validated',
            'rejected'
        )),

    content_status TEXT NOT NULL DEFAULT 'temporary'
        CHECK (content_status IN (
            'temporary',
            'validated',
            'published',
            'archived'
        )),

    source_id TEXT
        REFERENCES learning_content_sources(id) ON DELETE RESTRICT,

    expires_at INTEGER,
    archived_at INTEGER,

    created_at INTEGER NOT NULL DEFAULT (unixepoch()),

    CHECK (
        archived_at IS NULL OR content_status = 'archived'
    )
);

-- =========================================================
-- 8. LEARNING SESSIONS
-- =========================================================

CREATE TABLE learning_sessions (
    id TEXT PRIMARY KEY,

    user_id TEXT NOT NULL
        REFERENCES users(id) ON DELETE RESTRICT,

    skill_id TEXT NOT NULL
        REFERENCES learning_skills(id) ON DELETE RESTRICT,

    plan_id TEXT
        REFERENCES learning_plans(id) ON DELETE RESTRICT,

    branch_id TEXT
        REFERENCES learning_branches(id) ON DELETE RESTRICT,

    status TEXT NOT NULL DEFAULT 'active'
        CHECK (status IN (
            'active',
            'completed',
            'abandoned'
        )),

    started_at INTEGER NOT NULL DEFAULT (unixepoch()),
    finished_at INTEGER,

    duration_seconds INTEGER NOT NULL DEFAULT 0
        CHECK (duration_seconds >= 0),

    score REAL NOT NULL DEFAULT 0
        CHECK (score BETWEEN 0 AND 100),

    CHECK (
        finished_at IS NULL OR finished_at >= started_at
    )
);

-- =========================================================
-- 9. PERMANENT ANSWER HISTORY
-- =========================================================

CREATE TABLE learning_attempts (
    id TEXT PRIMARY KEY,

    user_id TEXT NOT NULL
        REFERENCES users(id) ON DELETE RESTRICT,

    question_id TEXT NOT NULL
        REFERENCES learning_questions(id) ON DELETE RESTRICT,

    session_id TEXT
        REFERENCES learning_sessions(id) ON DELETE RESTRICT,

    answer_payload TEXT NOT NULL,

    is_correct INTEGER NOT NULL
        CHECK (is_correct IN (0, 1)),

    score REAL NOT NULL DEFAULT 0
        CHECK (score BETWEEN 0 AND 100),

    response_time_ms INTEGER
        CHECK (
            response_time_ms IS NULL
            OR response_time_ms >= 0
        ),

    created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- =========================================================
-- 10. SMART REVIEW SYSTEM
-- =========================================================

CREATE TABLE learning_review_schedule (
    id TEXT PRIMARY KEY,

    user_id TEXT NOT NULL
        REFERENCES users(id) ON DELETE RESTRICT,

    skill_id TEXT NOT NULL
        REFERENCES learning_skills(id) ON DELETE RESTRICT,

    branch_id TEXT
        REFERENCES learning_branches(id) ON DELETE RESTRICT,

    knowledge_key TEXT NOT NULL,

    interval_days INTEGER NOT NULL DEFAULT 1
        CHECK (interval_days > 0),

    repetition_count INTEGER NOT NULL DEFAULT 0
        CHECK (repetition_count >= 0),

    ease_factor REAL NOT NULL DEFAULT 2.5
        CHECK (ease_factor >= 1.3),

    due_at INTEGER NOT NULL,
    last_reviewed_at INTEGER,

    status TEXT NOT NULL DEFAULT 'scheduled'
        CHECK (status IN (
            'scheduled',
            'completed',
            'cancelled'
        )),

    created_at INTEGER NOT NULL DEFAULT (unixepoch()),

    UNIQUE (user_id, skill_id, knowledge_key)
);

-- =========================================================
-- 11. CONTENT ASSETS
-- =========================================================

CREATE TABLE learning_content_assets (
    id TEXT PRIMARY KEY,

    skill_id TEXT NOT NULL
        REFERENCES learning_skills(id) ON DELETE RESTRICT,

    branch_id TEXT
        REFERENCES learning_branches(id) ON DELETE RESTRICT,

    source_id TEXT
        REFERENCES learning_content_sources(id) ON DELETE RESTRICT,

    asset_type TEXT NOT NULL
        CHECK (asset_type IN (
            'audio',
            'video',
            'image',
            'document',
            'text'
        )),

    asset_key TEXT NOT NULL,

    metadata TEXT NOT NULL DEFAULT '{}',

    validation_status TEXT NOT NULL DEFAULT 'pending'
        CHECK (validation_status IN (
            'pending',
            'approved',
            'rejected'
        )),

    created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- =========================================================
-- 12. CONTENT GENERATION LOGS
-- =========================================================

CREATE TABLE learning_generation_logs (
    id TEXT PRIMARY KEY,

    skill_id TEXT
        REFERENCES learning_skills(id) ON DELETE RESTRICT,

    branch_id TEXT
        REFERENCES learning_branches(id) ON DELETE RESTRICT,

    generation_type TEXT NOT NULL,

    provider TEXT,

    input_hash TEXT,
    output_hash TEXT,

    validation_status TEXT NOT NULL DEFAULT 'pending'
        CHECK (validation_status IN (
            'pending',
            'approved',
            'rejected'
        )),

    error_message TEXT,

    created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- =========================================================
-- 13. SPEAKING PRACTICE
-- Audio files are stored externally, e.g. Cloudflare R2.
-- =========================================================

CREATE TABLE learning_speaking_attempts (
    id TEXT PRIMARY KEY,

    user_id TEXT NOT NULL
        REFERENCES users(id) ON DELETE RESTRICT,

    session_id TEXT
        REFERENCES learning_sessions(id) ON DELETE RESTRICT,

    branch_id TEXT
        REFERENCES learning_branches(id) ON DELETE RESTRICT,

    audio_asset_key TEXT,
    transcript TEXT,

    pronunciation_score REAL
        CHECK (
            pronunciation_score IS NULL
            OR pronunciation_score BETWEEN 0 AND 100
        ),

    fluency_score REAL
        CHECK (
            fluency_score IS NULL
            OR fluency_score BETWEEN 0 AND 100
        ),

    accuracy_score REAL
        CHECK (
            accuracy_score IS NULL
            OR accuracy_score BETWEEN 0 AND 100
        ),

    feedback TEXT,

    created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- =========================================================
-- 14. STREAK SYSTEM
-- =========================================================

CREATE TABLE learning_streaks (
    user_id TEXT PRIMARY KEY
        REFERENCES users(id) ON DELETE RESTRICT,

    current_streak INTEGER NOT NULL DEFAULT 0
        CHECK (current_streak >= 0),

    longest_streak INTEGER NOT NULL DEFAULT 0
        CHECK (longest_streak >= current_streak),

    last_activity_date TEXT,

    freezes_available INTEGER NOT NULL DEFAULT 0
        CHECK (freezes_available >= 0),

    updated_at INTEGER NOT NULL DEFAULT (unixepoch())
);

CREATE TABLE learning_daily_activity (
    id TEXT PRIMARY KEY,

    user_id TEXT NOT NULL
        REFERENCES users(id) ON DELETE RESTRICT,

    activity_date TEXT NOT NULL,

    duration_seconds INTEGER NOT NULL DEFAULT 0
        CHECK (duration_seconds >= 0),

    completed_exercises INTEGER NOT NULL DEFAULT 0
        CHECK (completed_exercises >= 0),

    xp_earned INTEGER NOT NULL DEFAULT 0
        CHECK (xp_earned >= 0),

    created_at INTEGER NOT NULL DEFAULT (unixepoch()),

    UNIQUE (user_id, activity_date)
);

CREATE TABLE learning_streak_freezes (
    id TEXT PRIMARY KEY,

    user_id TEXT NOT NULL
        REFERENCES users(id) ON DELETE RESTRICT,

    freeze_date TEXT NOT NULL,

    status TEXT NOT NULL DEFAULT 'available'
        CHECK (status IN (
            'available',
            'used',
            'expired'
        )),

    created_at INTEGER NOT NULL DEFAULT (unixepoch()),
    used_at INTEGER,

    UNIQUE (user_id, freeze_date),

    CHECK (
        (status = 'used' AND used_at IS NOT NULL)
        OR
        (status != 'used')
    )
);

-- =========================================================
-- 15. INDEXES
-- =========================================================

CREATE INDEX idx_skill_categories_category
ON learning_skill_categories(category_id);

CREATE INDEX idx_skill_progress_user
ON learning_skill_progress(user_id);

CREATE INDEX idx_user_knowledge_user
ON learning_user_knowledge(user_id, skill_id);

CREATE INDEX idx_plans_user_status
ON learning_plans(user_id, status);

CREATE INDEX idx_plan_items_plan
ON learning_plan_items(plan_id, sequence_number);

CREATE INDEX idx_plan_items_branch
ON learning_plan_items(branch_id);

CREATE INDEX idx_assessments_user
ON learning_assessments(user_id, created_at);

CREATE INDEX idx_assessment_answers_question
ON learning_assessment_answers(question_id);

CREATE INDEX idx_exercise_templates_skill
ON learning_exercise_templates(skill_id, validation_status);

CREATE INDEX idx_question_registry_skill
ON learning_question_registry(skill_id, content_status);

CREATE INDEX idx_question_registry_expiry
ON learning_question_registry(content_status, expires_at);

CREATE INDEX idx_sessions_user
ON learning_sessions(user_id, started_at);

CREATE INDEX idx_sessions_skill
ON learning_sessions(skill_id, started_at);

CREATE INDEX idx_attempts_user
ON learning_attempts(user_id, created_at);

CREATE INDEX idx_attempts_question
ON learning_attempts(question_id);

CREATE INDEX idx_review_due
ON learning_review_schedule(user_id, status, due_at);

CREATE INDEX idx_content_assets_branch
ON learning_content_assets(branch_id);

CREATE INDEX idx_content_assets_source
ON learning_content_assets(source_id);

CREATE INDEX idx_generation_status
ON learning_generation_logs(validation_status, created_at);

CREATE INDEX idx_speaking_user
ON learning_speaking_attempts(user_id, created_at);

CREATE INDEX idx_daily_activity_user
ON learning_daily_activity(user_id, activity_date);

CREATE INDEX idx_streak_freezes_user
ON learning_streak_freezes(user_id, status);

-- =========================================================
-- 16. PROTECT PERMANENT QUESTION HISTORY
-- =========================================================

CREATE TRIGGER trg_protect_attempted_question_delete
BEFORE DELETE ON learning_questions
WHEN EXISTS (
    SELECT 1
    FROM learning_attempts
    WHERE question_id = OLD.id
)
OR EXISTS (
    SELECT 1
    FROM learning_assessment_answers
    WHERE question_id = OLD.id
)
BEGIN
    SELECT RAISE(
        ABORT,
        'Question has permanent learning history'
    );
END;

-- =========================================================
-- 17. PROTECT PERMANENT ANSWER RECORDS
-- =========================================================

CREATE TRIGGER trg_protect_learning_attempt_update
BEFORE UPDATE ON learning_attempts
BEGIN
    SELECT RAISE(
        ABORT,
        'Learning attempt history is immutable'
    );
END;

CREATE TRIGGER trg_protect_learning_attempt_delete
BEFORE DELETE ON learning_attempts
BEGIN
    SELECT RAISE(
        ABORT,
        'Learning attempt history cannot be deleted'
    );
END;

CREATE TRIGGER trg_protect_assessment_answer_update
BEFORE UPDATE ON learning_assessment_answers
BEGIN
    SELECT RAISE(
        ABORT,
        'Assessment answer history is immutable'
    );
END;

CREATE TRIGGER trg_protect_assessment_answer_delete
BEFORE DELETE ON learning_assessment_answers
BEGIN
    SELECT RAISE(
        ABORT,
        'Assessment answer history cannot be deleted'
    );
END;
-- Protect used questions from content modification.

CREATE TRIGGER trg_protect_attempted_question_update
BEFORE UPDATE ON learning_questions
WHEN EXISTS (
    SELECT 1
    FROM learning_attempts
    WHERE question_id = OLD.id
)
OR EXISTS (
    SELECT 1
    FROM learning_assessment_answers
    WHERE question_id = OLD.id
)
BEGIN
    SELECT RAISE(
        ABORT,
        'Question with permanent learning history cannot be modified'
    );
END;

-- =========================================================
-- END OF MIGRATION 0002
-- =========================================================
