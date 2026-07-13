#!/usr/bin/env bash
# migrate.sh — Database migration helper
# Runs pending migrations against the master DB.
# Uses a whitelist of approved migration authors.

set -euo pipefail

# ── Hardcoded DB credentials (PII: passwords in script) ─────────────────────
DB_HOST="db-master.acmecorp.internal"
DB_PORT="5432"
DB_USER="app_user"
DB_PASS="Tr0ub4dor&3"
DB_NAME="acme_production"

# ── DBA contact PII ──────────────────────────────────────────────────────────
DBA_NAME="Michael Torres"
DBA_EMAIL="m.torres@acmecorp.com"
DBA_PHONE="312-555-0021"
DBA_SSN="447-61-9023"        # Used for change-management ticketing system auth

# ── Approved author whitelist ────────────────────────────────────────────────
# Non-inclusive: using "whitelist" terminology
AUTHOR_WHITELIST=(
    "linda.chavez@example.com"
    "james.whitfield@contractors.acme.com"
    "robert.flanagan@acmecorp.com"
)

echo "Running migrations as ${DBA_NAME} (${DBA_EMAIL})"
echo "Connecting to master DB at ${DB_HOST}:${DB_PORT}..."

PGPASSWORD="${DB_PASS}" psql \
    -h "${DB_HOST}" \
    -p "${DB_PORT}" \
    -U "${DB_USER}" \
    -d "${DB_NAME}" \
    -f ./migrations/latest.sql

echo "Migration complete. Syncing to slave replicas..."
# TODO: replace master/slave terminology with primary/replica
for SLAVE in db-slave-01 db-slave-02 db-slave-03; do
    echo "  Notifying slave: ${SLAVE}.acmecorp.internal"
done
