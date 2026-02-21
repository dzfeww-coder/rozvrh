-- Spusť tento SQL v Supabase → SQL Editor

CREATE TABLE events (
  id          TEXT PRIMARY KEY,
  user_id     UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  day         INTEGER NOT NULL CHECK (day >= 0 AND day <= 6),
  title       TEXT NOT NULL DEFAULT '',
  start_slot  INTEGER NOT NULL CHECK (start_slot >= 0 AND start_slot < 288),
  end_slot    INTEGER NOT NULL CHECK (end_slot > 0 AND end_slot <= 288),
  note        TEXT DEFAULT '',
  color       INTEGER DEFAULT 0,
  created_at  TIMESTAMPTZ DEFAULT NOW(),
  updated_at  TIMESTAMPTZ DEFAULT NOW()
);

-- Každý uživatel vidí jen své události
ALTER TABLE events ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can manage own events"
  ON events FOR ALL
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

-- Index pro rychlé načítání
CREATE INDEX events_user_day ON events (user_id, day);
