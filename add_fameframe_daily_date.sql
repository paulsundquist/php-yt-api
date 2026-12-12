-- Add an optional daily_date to fameframe so specific cards can be curated
-- into "Daily FameFrame" batches (6 cards per date). Cards with daily_date
-- IS NULL are unaffected and keep showing up only in the normal bucket flow.
USE youtube_api;

ALTER TABLE fameframe
  ADD COLUMN daily_date DATE DEFAULT NULL AFTER tags,
  ADD KEY idx_daily_date (daily_date);
