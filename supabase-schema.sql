-- Optional Supabase schema for Dora-Study Pocket cloud persistence.
-- Run this in your Supabase SQL Editor, then set SUPABASE_URL and
-- SUPABASE_SERVICE_ROLE_KEY in server/.env.

CREATE TABLE IF NOT EXISTS dora_app_state (
  id TEXT PRIMARY KEY,
  state JSONB NOT NULL,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Enable Row Level Security (backend uses service_role key to manage state)
ALTER TABLE dora_app_state ENABLE ROW LEVEL SECURITY;
