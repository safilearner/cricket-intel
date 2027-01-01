CREATE TABLE IF NOT EXISTS venues (
    venue_id   SERIAL PRIMARY KEY,
    name       TEXT NOT NULL,
    city       TEXT,
    UNIQUE (name, city)
);

CREATE TABLE IF NOT EXISTS players (
    player_id      TEXT PRIMARY KEY,
    full_name      TEXT NOT NULL,
    batting_hand   TEXT,
    bowling_style  TEXT
);

CREATE TABLE IF NOT EXISTS matches (
    match_id       TEXT PRIMARY KEY,
    match_date     DATE NOT NULL,
    match_type     TEXT NOT NULL,
    venue_id       INT REFERENCES venues(venue_id),
    team_a         TEXT NOT NULL,
    team_b         TEXT NOT NULL,
    toss_winner    TEXT,
    toss_decision  TEXT,
    winner         TEXT
);

CREATE TABLE IF NOT EXISTS deliveries (
    match_id        TEXT NOT NULL REFERENCES matches(match_id),
    innings         SMALLINT NOT NULL,
    delivery_seq    INT NOT NULL,
    over_number     SMALLINT NOT NULL,
    ball_in_over    SMALLINT NOT NULL,
    batter_id       TEXT NOT NULL REFERENCES players(player_id),
    bowler_id       TEXT NOT NULL REFERENCES players(player_id),
    non_striker_id  TEXT NOT NULL REFERENCES players(player_id),
    runs_batter     SMALLINT NOT NULL DEFAULT 0,
    runs_extras     SMALLINT NOT NULL DEFAULT 0,
    runs_total      SMALLINT NOT NULL DEFAULT 0,
    extra_type      TEXT,
    PRIMARY KEY (match_id, innings, delivery_seq)
);

CREATE TABLE IF NOT EXISTS wickets (
    wicket_id      SERIAL PRIMARY KEY,
    match_id       TEXT NOT NULL,
    innings        SMALLINT NOT NULL,
    delivery_seq   INT NOT NULL,
    player_out_id  TEXT NOT NULL REFERENCES players(player_id),
    wicket_kind    TEXT NOT NULL,
    fielder_name   TEXT,
    FOREIGN KEY (match_id, innings, delivery_seq)
        REFERENCES deliveries(match_id, innings, delivery_seq)
);
