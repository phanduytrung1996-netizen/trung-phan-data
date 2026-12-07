-- Trung Phan Data v1.0.0 — Cloudflare D1 Schema (MIT License)
CREATE TABLE IF NOT EXISTS app_state (
  id TEXT PRIMARY KEY,
  payload TEXT NOT NULL,
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS items (
  code TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  item_group TEXT NOT NULL DEFAULT 'Vật tư',
  unit TEXT NOT NULL DEFAULT 'cái',
  opening_stock REAL NOT NULL DEFAULT 0,
  min_stock REAL NOT NULL DEFAULT 10,
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS ledger_transactions (
  id TEXT PRIMARY KEY,
  tx_date TEXT NOT NULL,
  ref_code TEXT NOT NULL,
  tx_type TEXT NOT NULL,
  item_code TEXT NOT NULL,
  qty REAL NOT NULL DEFAULT 0,
  note TEXT NOT NULL DEFAULT '',
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS returns_incidents (
  id TEXT PRIMARY KEY,
  inc_date TEXT NOT NULL,
  item_code TEXT NOT NULL,
  qty REAL NOT NULL DEFAULT 0,
  cost INTEGER NOT NULL DEFAULT 0,
  reason TEXT NOT NULL DEFAULT '',
  status TEXT NOT NULL DEFAULT 'Đang xử lý',
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE INDEX IF NOT EXISTS idx_ledger_date ON ledger_transactions(tx_date);
CREATE INDEX IF NOT EXISTS idx_ledger_item ON ledger_transactions(item_code);
CREATE INDEX IF NOT EXISTS idx_returns_date ON returns_incidents(inc_date);
