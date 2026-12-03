-- this is for report a, need it so it goes straight to the play and filter on date range
create index userPlayed on plays (user_id, played_at);

-- this is for b,need it so we don't need to scan the whole table to find the rows that are in that date range
CREATE INDEX IF NOT EXISTS idx_plays_played_at ON plays (played_at);
ANALYZE plays;