CREATE TABLE IF NOT EXISTS papers (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  authors TEXT DEFAULT '',
  abstract TEXT DEFAULT '',
  category TEXT DEFAULT 'Other',
  tags TEXT DEFAULT '[]',
  pdf_key TEXT NOT NULL,
  pdf_original_name TEXT DEFAULT '',
  published_at TEXT NOT NULL,
  published_at_display TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS comments (
  id TEXT PRIMARY KEY,
  paper_id TEXT NOT NULL,
  author TEXT DEFAULT 'Anonymous',
  review TEXT NOT NULL,
  rating INTEGER,
  created_at TEXT NOT NULL,
  created_at_display TEXT NOT NULL,
  FOREIGN KEY (paper_id) REFERENCES papers(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_comments_paper ON comments(paper_id);
