-- 0 = the taster kept this note out of the results; only they see it.
ALTER TABLE tastings ADD COLUMN note_public INTEGER NOT NULL DEFAULT 1;
