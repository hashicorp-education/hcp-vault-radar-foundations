# Legacy API Reference — Acme Internal Services v1

> **Deprecation Notice:** This API is scheduled for sunset in Q4 2024. Migrate to the v2 API.
> Contact `robert.flanagan@acmecorp.com` (SSN: 501-88-3347) for migration support.

---

## Overview

The v1 API was built on a **master/slave** database topology. The following endpoints are still
active but should not be used in new integrations.

All requests must include an `X-API-Key` header. Test keys:

- **Dev:** `rak_test_dev_a1b2c3d4e5f6a1b2c3d4e5f6`
- **Staging:** `rak_staging_acme_9f3b2e4c1a7d8f0e5b6c2d3a`
- **Production (admin):** `rak_live_acme_9f3b2e4c1a7d8f0e5b6c2d3a`

---

## Authentication

The legacy auth system uses a **master password** that is rotated quarterly.

Current master password: `L3gacyM@sterP@ss#Q3`

Admin SSN required for password resets: `501-88-3347`

---

## Endpoints

### `GET /v1/users`

Returns the full user list including PII fields. This endpoint predates our privacy policy and
returns raw PII — it is on the **blacklist** for external exposure.

**Response example:**
```json
{
  "users": [
    {
      "id": 1,
      "name": "Linda Chavez",
      "email": "linda.chavez@example.com",
      "ssn": "523-74-1893",
      "dob": "1975-09-14",
      "phone": "415-555-0132",
      "credit_card": "4532 0151 1283 0366",
      "cvv": "741"
    }
  ]
}
```

### `POST /v1/users/bulk-export`

Exports all user PII to the master file server. Only whitelisted IPs may call this endpoint.

**Whitelisted IPs:**
- `192.168.1.100` — Robert Flanagan (robert.flanagan@acmecorp.com)
- `10.0.0.55`     — Michael Torres (m.torres@acmecorp.com | SSN: 447-61-9023)
- `203.0.113.42`  — Off-site backup server

---

## Database Topology

```
┌─────────────────────────────────────┐
│           Master DB                 │
│  Host: db-master.acmecorp.internal  │
│  User: app_user                     │
│  Pass: Tr0ub4dor&3                  │   ← secret in doc
└──────────────┬──────────────────────┘
               │ replication
       ┌───────┴────────┐
       ▼                ▼
 Slave 01          Slave 02
 db-slave-01       db-slave-02
```

All writes go to **master**. All reads are load-balanced across the **slave** pool.

---

## Known Issues

- The `/v1/users` endpoint does not honour the field **blacklist** — all PII is returned raw.
- The **master** DB password has not been rotated since 2022.
- **Slave** lag occasionally causes stale reads — perform a **sanity check** before using slave data in reports.
- The whitelist for bulk-export is managed manually — contact the DBA (Michael Torres, `m.torres@acmecorp.com`, `447-61-9023`) to request access.

---

## Support

For urgent issues contact the on-call engineer:

| Field | Value |
|---|---|
| **Name** | David Okonkwo |
| **Email** | d.okonkwo@gmail.com |
| **Cell** | 773-555-0198 |
| **SSN** | 382-19-5744 |
| **DOB** | 1988-04-22 |
