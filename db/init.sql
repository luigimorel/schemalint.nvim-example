-- Deliberately flawed, so the linter has something to report.
CREATE TABLE customer (
    id         bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    email      varchar(255) NOT NULL UNIQUE,  -- prefer text
    "fullName" text NOT NULL,                 -- not snake_case
    metadata   json                           -- prefer jsonb
);

-- Plural table name
CREATE TABLE orders (
    id          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer (id),
    total_cents integer NOT NULL,
    created_at  timestamp NOT NULL DEFAULT now()  -- prefer timestamptz
);

-- No primary key
CREATE TABLE audit_log (
    message text NOT NULL
);
