CREATE TABLE IF NOT EXISTS trips (
    "id"           UUID           PRIMARY KEY   NOT NULL    DEFAULT gen_random_uuid(),
    "destination"  VARCHAR(100)                 NOT NULL,
    "owner_email"  VARCHAR(100)                 NOT NULL,
    "ower_name"    VARCHAR(100)                 NOT NULL,
    "is_confirmed" BOOLEAN                      NOT NULL    DEFAULT FALSE,
    "starts_at"    TIMESTAMP                    NOT NULL,
    "ends_at"      TIMESTAMP                    NOT NULL,
);

---- create above / drop below ----

DROP TABLE IF EXISTS trips;