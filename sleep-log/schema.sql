CREATE TABLE IF NOT EXISTS sleep_data (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    entry_date TEXT NOT NULL UNIQUE,

    bedtime TEXT NOT NULL,
    sleep_attempt INTEGER NOT NULL,
    fell_asleep TEXT NOT NULL,
    final_wake TEXT NOT NULL,
    out_of_bed TEXT NOT NULL,
    awakenings INTEGER NOT NULL,

    sleepiness INTEGER CHECK (sleepiness BETWEEN 1 AND 10),
    caffeine INTEGER CHECK (caffeine IN (0, 1)),
    naps INTEGER CHECK (naps IN (0, 1)),

    created_at TEXT DEFAULT CURRENT_TIMESTAMPS 
);
