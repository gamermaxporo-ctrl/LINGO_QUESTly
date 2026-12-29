
PRAGMA foreign_keys = ON;

-- =========================================
-- LINGO QUESTly | K1
-- Initial Database Architecture
-- Version target: 5.0.0.0.0
-- Cloudflare D1 / SQLite
-- =========================================

-- 1. ACCOUNTS AND PROFILES

CREATE TABLE users (
    id TEXT PRIMARY KEY,
    email TEXT UNIQUE,
    auth_provider TEXT,
    provider_user_id TEXT,
    lingo_id TEXT UNIQUE,
    status TEXT NOT NULL DEFAULT 'active'
        CHECK(status IN ('active','suspended','banned')),
    created_at INTEGER NOT NULL DEFAULT (unixepoch()),
    updated_at INTEGER NOT NULL DEFAULT (unixepoch()),
    UNIQUE(auth_provider, provider_user_id)
);

CREATE TABLE profiles (
    user_id TEXT PRIMARY KEY REFERENCES users(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    nickname TEXT,
    gender_category TEXT NOT NULL
        CHECK(gender_category IN ('male','female')),
    avatar_id TEXT,
    level INTEGER NOT NULL DEFAULT 1,
    learning_days INTEGER NOT NULL DEFAULT 0,
    profile_image TEXT,
    created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

CREATE TABLE user_settings (
    user_id TEXT PRIMARY KEY REFERENCES users(id),
    language TEXT DEFAULT 'fa',
    notifications_enabled INTEGER DEFAULT 1,
    privacy_settings TEXT DEFAULT '{}',
    updated_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- 2. LEARNING SYSTEM

CREATE TABLE learning_categories (
    id TEXT PRIMARY KEY,
    code TEXT UNIQUE NOT NULL,
    title TEXT NOT NULL,
    color TEXT,
    minimum_branches INTEGER NOT NULL DEFAULT 100,
    display_order INTEGER NOT NULL
);

CREATE TABLE learning_branches (
    id TEXT PRIMARY KEY,
    category_id TEXT NOT NULL REFERENCES learning_categories(id),
    parent_id TEXT REFERENCES learning_branches(id),
    title TEXT NOT NULL,
    description TEXT,
    sequence_number INTEGER NOT NULL,
    difficulty TEXT,
    is_active INTEGER NOT NULL DEFAULT 1,
    UNIQUE(category_id, sequence_number)
);

CREATE TABLE learning_lessons (
    id TEXT PRIMARY KEY,
    branch_id TEXT NOT NULL REFERENCES learning_branches(id),
    title TEXT NOT NULL,
    content TEXT NOT NULL,
    video_url TEXT,
    lesson_type TEXT NOT NULL,
    sequence_number INTEGER NOT NULL
);

CREATE TABLE learning_questions (
    id TEXT PRIMARY KEY,
    branch_id TEXT NOT NULL REFERENCES learning_branches(id),
    question TEXT NOT NULL,
    options TEXT NOT NULL,
    answer_key TEXT NOT NULL,
    explanation TEXT,
    difficulty INTEGER DEFAULT 1
);

CREATE TABLE learning_progress (
    user_id TEXT NOT NULL REFERENCES users(id),
    branch_id TEXT NOT NULL REFERENCES learning_branches(id),
    completed INTEGER NOT NULL DEFAULT 0,
    score REAL DEFAULT 0,
    attempts INTEGER DEFAULT 0,
    completed_at INTEGER,
    PRIMARY KEY(user_id, branch_id)
);

CREATE TABLE learning_activity (
    id TEXT PRIMARY KEY,
    user_id TEXT NOT NULL REFERENCES users(id),
    activity_type TEXT NOT NULL,
    activity_date TEXT NOT NULL,
    duration_seconds INTEGER DEFAULT 0,
    score REAL DEFAULT 0
);

-- 3. LEAGUES AND COMPETITIONS

CREATE TABLE league_seasons (
    id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    starts_at INTEGER NOT NULL,
    ends_at INTEGER NOT NULL,
    status TEXT DEFAULT 'scheduled'
);

CREATE TABLE leagues (
    id TEXT PRIMARY KEY,
    season_id TEXT NOT NULL REFERENCES league_seasons(id),
    title TEXT NOT NULL,
    tier INTEGER NOT NULL,
    minimum_players INTEGER DEFAULT 1
);

CREATE TABLE league_members (
    league_id TEXT NOT NULL REFERENCES leagues(id),
    user_id TEXT NOT NULL REFERENCES users(id),
    points INTEGER NOT NULL DEFAULT 0,
    wins INTEGER NOT NULL DEFAULT 0,
    losses INTEGER NOT NULL DEFAULT 0,
    joined_at INTEGER NOT NULL DEFAULT (unixepoch()),
    PRIMARY KEY(league_id, user_id)
);

CREATE TABLE matches (
    id TEXT PRIMARY KEY,
    match_type TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'waiting',
    created_at INTEGER NOT NULL DEFAULT (unixepoch()),
    finished_at INTEGER
);

CREATE TABLE match_players (
    match_id TEXT NOT NULL REFERENCES matches(id),
    user_id TEXT NOT NULL REFERENCES users(id),
    score INTEGER DEFAULT 0,
    result TEXT,
    PRIMARY KEY(match_id, user_id)
);

-- 4. ONLINE CHAT

CREATE TABLE chat_rooms (
    id TEXT PRIMARY KEY,
    room_type TEXT NOT NULL,
    title TEXT,
    created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

CREATE TABLE chat_members (
    room_id TEXT NOT NULL REFERENCES chat_rooms(id),
    user_id TEXT NOT NULL REFERENCES users(id),
    joined_at INTEGER NOT NULL DEFAULT (unixepoch()),
    PRIMARY KEY(room_id, user_id)
);

CREATE TABLE chat_messages (
    id TEXT PRIMARY KEY,
    room_id TEXT NOT NULL REFERENCES chat_rooms(id),
    sender_id TEXT NOT NULL REFERENCES users(id),
    message_type TEXT NOT NULL DEFAULT 'text',
    message_content TEXT NOT NULL,
    created_at INTEGER NOT NULL DEFAULT (unixepoch()),
    deleted_at INTEGER
);

CREATE TABLE chat_moderation (
    id TEXT PRIMARY KEY,
    user_id TEXT NOT NULL REFERENCES users(id),
    moderator_id TEXT,
    action_type TEXT NOT NULL,
    reason TEXT,
    created_at INTEGER NOT NULL DEFAULT (unixepoch()),
    expires_at INTEGER
);

-- 5. STORE AND AVATAR CUSTOMIZATION

CREATE TABLE store_categories (
    id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    category_type TEXT NOT NULL,
    display_order INTEGER DEFAULT 0
);

CREATE TABLE store_items (
    id TEXT PRIMARY KEY,
    category_id TEXT NOT NULL REFERENCES store_categories(id),
    title TEXT NOT NULL,
    description TEXT,
    rarity TEXT,
    price_gemix INTEGER DEFAULT 0,
    asset_key TEXT,
    gender_category TEXT DEFAULT 'all',
    is_active INTEGER DEFAULT 1,
    created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

CREATE TABLE avatar_presets (
    id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    gender_category TEXT NOT NULL
        CHECK(gender_category IN ('male','female')),
    rarity TEXT,
    asset_key TEXT NOT NULL,
    price_gemix INTEGER DEFAULT 0,
    is_active INTEGER DEFAULT 1
);

CREATE TABLE avatar_item_combinations (
    id TEXT PRIMARY KEY,
    avatar_preset_id TEXT REFERENCES avatar_presets(id),
    item_id TEXT NOT NULL REFERENCES store_items(id),
    compatibility_data TEXT
);

CREATE TABLE user_inventory (
    id TEXT PRIMARY KEY,
    user_id TEXT NOT NULL REFERENCES users(id),
    item_id TEXT NOT NULL REFERENCES store_items(id),
    quantity INTEGER NOT NULL DEFAULT 1,
    acquired_at INTEGER NOT NULL DEFAULT (unixepoch()),
    UNIQUE(user_id, item_id)
);

CREATE TABLE user_avatar_equipment (
    user_id TEXT NOT NULL REFERENCES users(id),
    item_id TEXT NOT NULL REFERENCES store_items(id),
    equipment_slot TEXT NOT NULL,
    equipped_at INTEGER NOT NULL DEFAULT (unixepoch()),
    PRIMARY KEY(user_id, equipment_slot)
);

-- 6. READY MESSAGES AND EMOJIS

CREATE TABLE quick_messages (
    id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    message_text TEXT NOT NULL,
    price_gemix INTEGER DEFAULT 0,
    is_active INTEGER DEFAULT 1
);

CREATE TABLE emojis (
    id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    asset_key TEXT NOT NULL,
    rarity TEXT,
    price_gemix INTEGER DEFAULT 0,
    is_animated INTEGER DEFAULT 0,
    is_active INTEGER DEFAULT 1
);

CREATE TABLE user_chat_items (
    user_id TEXT NOT NULL REFERENCES users(id),
    item_type TEXT NOT NULL
        CHECK(item_type IN ('quick_message','emoji')),
    item_id TEXT NOT NULL,
    acquired_at INTEGER NOT NULL DEFAULT (unixepoch()),
    PRIMARY KEY(user_id, item_type, item_id)
);

-- 7. GEMIX AND ARSE WALLETS

CREATE TABLE wallets (
    user_id TEXT PRIMARY KEY REFERENCES users(id),
    gemix_balance INTEGER NOT NULL DEFAULT 0,
    arse_balance INTEGER NOT NULL DEFAULT 0,
    updated_at INTEGER NOT NULL DEFAULT (unixepoch()),
    CHECK(gemix_balance >= 0),
    CHECK(arse_balance >= 0)
);

CREATE TABLE wallet_transactions (
    id TEXT PRIMARY KEY,
    user_id TEXT NOT NULL REFERENCES users(id),
    currency TEXT NOT NULL
        CHECK(currency IN ('GEMIX','ARSE')),
    amount INTEGER NOT NULL,
    transaction_type TEXT NOT NULL,
    reference_id TEXT,
    created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- 8. FOLIX SUBSCRIPTIONS

CREATE TABLE subscription_plans (
    id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    duration_days INTEGER,
    price_toman INTEGER NOT NULL,
    benefits TEXT NOT NULL,
    is_active INTEGER DEFAULT 1
);

CREATE TABLE user_subscriptions (
    id TEXT PRIMARY KEY,
    user_id TEXT NOT NULL REFERENCES users(id),
    plan_id TEXT NOT NULL REFERENCES subscription_plans(id),
    starts_at INTEGER NOT NULL,
    expires_at INTEGER,
    status TEXT NOT NULL DEFAULT 'active',
    created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- 9. MARKETPLACE

CREATE TABLE marketplace_listings (
    id TEXT PRIMARY KEY,
    seller_id TEXT NOT NULL REFERENCES users(id),
    item_id TEXT NOT NULL REFERENCES store_items(id),
    price_gemix INTEGER NOT NULL,
    status TEXT NOT NULL DEFAULT 'listed',
    created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

CREATE TABLE marketplace_transactions (
    id TEXT PRIMARY KEY,
    listing_id TEXT NOT NULL REFERENCES marketplace_listings(id),
    seller_id TEXT NOT NULL REFERENCES users(id),
    buyer_id TEXT NOT NULL REFERENCES users(id),
    price_gemix INTEGER NOT NULL,
    status TEXT NOT NULL DEFAULT 'pending',
    created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

-- 10. LINGO HOME

CREATE TABLE home_worlds (
    id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    world_type TEXT NOT NULL,
    asset_key TEXT,
    is_public INTEGER DEFAULT 1,
    price_gemix INTEGER DEFAULT 0
);

CREATE TABLE player_homes (
    id TEXT PRIMARY KEY,
    owner_id TEXT NOT NULL REFERENCES users(id),
    title TEXT NOT NULL,
    world_id TEXT REFERENCES home_worlds(id),
    layout_data TEXT DEFAULT '{}',
    created_at INTEGER NOT NULL DEFAULT (unixepoch())
);

CREATE TABLE home_members (
    home_id TEXT NOT NULL REFERENCES player_homes(id),
    user_id TEXT NOT NULL REFERENCES users(id),
    role TEXT NOT NULL DEFAULT 'visitor',
    joined_at INTEGER NOT NULL DEFAULT (unixepoch()),
    PRIMARY KEY(home_id, user_id)
);

-- 11. INDEXES

CREATE INDEX idx_profiles_level
ON profiles(level);

CREATE INDEX idx_learning_branch_category
ON learning_branches(category_id, sequence_number);

CREATE INDEX idx_learning_progress_user
ON learning_progress(user_id);

CREATE INDEX idx_learning_activity_user
ON learning_activity(user_id, activity_date);

CREATE INDEX idx_league_members_points
ON league_members(league_id, points DESC);

CREATE INDEX idx_matches_status
ON matches(status, created_at);

CREATE INDEX idx_chat_messages_room
ON chat_messages(room_id, created_at);

CREATE INDEX idx_store_items_category
ON store_items(category_id, is_active);

CREATE INDEX idx_inventory_user
ON user_inventory(user_id);

CREATE INDEX idx_wallet_transactions_user
ON wallet_transactions(user_id, created_at);

CREATE INDEX idx_marketplace_status
ON marketplace_listings(status, created_at);

CREATE INDEX idx_subscriptions_user
ON user_subscriptions(user_id, status);

CREATE INDEX idx_home_members_user
ON home_members(user_id);
