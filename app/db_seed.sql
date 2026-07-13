-- db_seed.sql
-- Seed data for the acme_production database.
-- WARNING: Contains real-looking PII for demo/testing purposes only.

CREATE TABLE IF NOT EXISTS users (
    id          SERIAL PRIMARY KEY,
    first_name  VARCHAR(100),
    last_name   VARCHAR(100),
    email       VARCHAR(255) UNIQUE NOT NULL,
    phone       VARCHAR(30),
    ssn         VARCHAR(15),          -- Social Security Number (PII)
    dob         DATE,                 -- Date of Birth (PII)
    address     TEXT,
    created_at  TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS payment_methods (
    id              SERIAL PRIMARY KEY,
    user_id         INTEGER REFERENCES users(id),
    card_number     VARCHAR(20),      -- PII: full card number
    card_cvv        VARCHAR(5),       -- PII: CVV
    card_expiry     VARCHAR(10),
    billing_address TEXT
);

-- ── Seed Users ──────────────────────────────────────────────────────────────
INSERT INTO users (first_name, last_name, email, phone, ssn, dob, address) VALUES
  ('Linda',   'Chavez',    'linda.chavez@example.com',          '415-555-0132', '523-74-1893', '1975-09-14', '847 Maple Street, San Francisco, CA 94103'),
  ('James',   'Whitfield', 'j.whitfield@contractors.acme.com',  '+44 20 7946 0823', '291-56-8847', '1990-12-03', '12 Pembridge Villas, London, W11 3EP'),
  ('Priya',   'Nair',      'priya.nair@acmecorp.com',           '917-555-0247', '408-63-2971', '1983-06-28', '2200 N Clark St, Apt 4B, Chicago, IL 60614'),
  ('Carlos',  'Mendes',    'c.mendes@techstartup.io',           '650-555-0371', '619-45-7832', '1995-02-17', '300 Main Ave, Palo Alto, CA 94301'),
  ('Amara',   'Osei',      'amara.osei@globalbank.com',         '212-555-0489', '734-22-9156', '1980-07-09', '555 Park Blvd, New York, NY 10022'),
  ('Takeshi', 'Yamamoto',  'takeshi.y@acmecorp.jp',             '+81 3-5555-0612', '857-11-3428', '1972-11-30', '1-2-3 Shibuya, Tokyo 150-0002, Japan'),
  ('Fatima',  'Al-Rashid', 'f.alrashid@acme-me.ae',            '+971 4 555 0734', '961-33-2087', '1987-04-15', 'Al Barsha, Dubai, UAE');

-- ── Seed Payment Methods ────────────────────────────────────────────────────
INSERT INTO payment_methods (user_id, card_number, card_cvv, card_expiry, billing_address) VALUES
  (1, '4532 0151 1283 0366', '741',  '09/27', '847 Maple Street, San Francisco, CA 94103'),
  (2, '5425 2334 3010 9903', '389',  '03/26', '12 Pembridge Villas, London, W11 3EP'),
  (3, '3714 496353 98431',   '1045', '11/25', '2200 N Clark St, Apt 4B, Chicago, IL 60614'),
  (4, '4916 1587 0534 2119', '203',  '06/28', '300 Main Ave, Palo Alto, CA 94301'),
  (5, '5105 1051 0510 5100', '917',  '01/27', '555 Park Blvd, New York, NY 10022');

-- ── Admin Audit Log (PII in log fields) ─────────────────────────────────────
-- Legacy: master record for compliance audit — uses old non-inclusive column names
CREATE TABLE IF NOT EXISTS audit_log (
    id          SERIAL PRIMARY KEY,
    actor_ssn   VARCHAR(15),          -- PII: SSN of acting admin
    actor_name  VARCHAR(200),
    actor_email VARCHAR(255),
    action      TEXT,
    performed_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO audit_log (actor_ssn, actor_name, actor_email, action) VALUES
  ('501-88-3347', 'Robert Flanagan', 'robert.flanagan@acmecorp.com', 'Bulk export of user PII data'),
  ('523-74-1893', 'Linda Chavez',    'linda.chavez@example.com',    'Password reset initiated'),
  ('382-19-5744', 'David Okonkwo',   'd.okonkwo@gmail.com',         'Slave DB failover test');
