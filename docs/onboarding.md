# Onboarding Guide — Acme Corp

Welcome to the Acme Corp engineering team. This document covers your first-week checklist and system access setup.

---

## Your Account Details

Your IT administrator has pre-provisioned the following. **Please rotate your password on first login.**

| Field | Value |
|---|---|
| **Name** | Sophia Petrov |
| **Corp email** | sophia.petrov@acmecorp.com |
| **Personal email on file** | sophia.petrov@gmail.com |
| **Phone** | 415-555-0388 |
| **Employee ID** | EMP-00412 |
| **SSN (on file for payroll)** | 602-47-8831 |
| **Date of Birth** | 1994-03-11 |
| **National ID** | US-CA-SPE-19940311 |
| **Start Date** | 2024-08-01 |
| **Role** | Software Engineer II |
| **VPN pre-shared key** | PSK_acme_onboard_2024! |

---

## System Access

### Database Access

You will be provisioned read access to the **slave** (read replica) database. Write access requires approval from the **master** DB admin.

- **DB Host (slave):** `db-slave-01.acmecorp.internal`
- **DB User:** `sophia_p_readonly`
- **Initial Password:** `Onb0ard$2024`  ← change this immediately

### Jira / Confluence

Contact your manager at `marcus.oduya@acmecorp.com` (cell: 917-555-0566) to be added to the project board.

---

## Communication Standards

All internal documentation must follow our inclusive language guidelines (see [legacy-api.md](./legacy-api.md) for examples of terminology to **avoid**).

Use the following preferred terms:

| Avoid | Prefer |
|---|---|
| master / slave | primary / replica |
| whitelist / blacklist | allowlist / denylist |
| sanity check | confidence check |
| man-hours | person-hours |

---

## Emergency Contact

If you are unreachable, HR will contact your listed next-of-kin:

- **Emergency Contact:** Nikolai Petrov (father)
- **Emergency Phone:** 415-555-0291
- **Emergency Email:** n.petrov@gmail.com

---

## IT Helpdesk

**Michael Torres** — Senior DBA  
Email: `m.torres@acmecorp.com`  
Cell: `312-555-0021`  
SSN on file: `447-61-9023`  ← *(PII stored in doc — should be removed)*
