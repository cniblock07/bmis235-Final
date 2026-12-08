CREATE TABLE IF NOT EXISTS users (
 id TEXT PRIMARY KEY, email TEXT NOT NULL UNIQUE COLLATE NOCASE,
 password_hash TEXT NOT NULL, created_at INTEGER NOT NULL
);
CREATE TABLE IF NOT EXISTS sessions (
 token_hash TEXT PRIMARY KEY, user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
 expires_at INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS sessions_user ON sessions(user_id);
CREATE TABLE IF NOT EXISTS kitchens (
 id TEXT PRIMARY KEY, name TEXT NOT NULL, created_at INTEGER NOT NULL
);
CREATE TABLE IF NOT EXISTS kitchen_members (
 kitchen_id TEXT NOT NULL REFERENCES kitchens(id) ON DELETE CASCADE,
 user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
 role TEXT NOT NULL CHECK(role IN ('owner','member')),
 PRIMARY KEY(kitchen_id,user_id)
);
CREATE INDEX IF NOT EXISTS kitchen_members_user ON kitchen_members(user_id);
CREATE TABLE IF NOT EXISTS kitchen_invites (
 token_hash TEXT PRIMARY KEY, kitchen_id TEXT NOT NULL REFERENCES kitchens(id) ON DELETE CASCADE,
 created_by TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
 expires_at INTEGER NOT NULL, redeemed_at INTEGER
);
CREATE TABLE IF NOT EXISTS kitchen_state (
 kitchen_id TEXT PRIMARY KEY REFERENCES kitchens(id) ON DELETE CASCADE,
 inventory_json TEXT NOT NULL DEFAULT '[]',
 groceries_json TEXT NOT NULL DEFAULT '[]',
 meal_plans_json TEXT NOT NULL DEFAULT '{}',
 version INTEGER NOT NULL DEFAULT 0
);
