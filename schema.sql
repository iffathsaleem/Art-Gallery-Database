PRAGMA foreign_keys = ON;

CREATE TABLE artist (
    artist_id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    date_of_birth TEXT,
    date_of_death TEXT,
    country_of_birth TEXT,
    artist_epoch TEXT,
    primary_style TEXT
);

CREATE TABLE painting (
    painting_id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    paint_type TEXT,
    material TEXT,
    artistic_style TEXT,
    artist_id TEXT NOT NULL REFERENCES artist(artist_id)
);

CREATE TABLE exhibition (
    exhibition_id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    start_date TEXT,
    end_date TEXT
);

CREATE TABLE permanent_painting (
    permanent_id INTEGER PRIMARY KEY,
    painting_id TEXT NOT NULL REFERENCES painting(painting_id),
    purchase_id TEXT,
    display_status TEXT,
    purchase_cost TEXT
);

CREATE TABLE loaned_painting (
    loaned_id INTEGER PRIMARY KEY,
    painting_id TEXT NOT NULL REFERENCES painting(painting_id),
    lender TEXT,
    lendee TEXT,
    borrowed_date TEXT,
    returned_date TEXT
);

CREATE TABLE painting_exhibition (
    painting_id TEXT REFERENCES painting(painting_id),
    exhibition_id TEXT REFERENCES exhibition(exhibition_id),
    PRIMARY KEY (painting_id, exhibition_id)
);
