# vault-radar-pii-sample

Sample codebase containing **PII (Personally Identifiable Information)** and **non-inclusive language** for use with [HCP Vault Radar](https://developer.hashicorp.com/hcp/docs/vault-radar) scanning demos and tutorials.

## What Vault Radar will find

| Category | Examples in this repo |
|---|---|
| **PII** | Names, email addresses, SSNs, phone numbers, credit card numbers, passport numbers, dates of birth |
| **Non-inclusive language** | Deprecated terminology in comments, docs, and variable names |

## Repository structure

```
vault-radar-pii-sample/
├── README.md
├── .gitignore
├── app/
│   ├── main.py               # Python app with hardcoded PII in config
│   ├── user_service.py       # User data with real-looking PII records
│   ├── db_seed.sql           # SQL seed file with PII records
│   └── config.py             # App config with PII + non-inclusive terms
├── scripts/
│   ├── migrate.sh            # Shell script with hardcoded PII
│   └── setup.js              # Node.js setup with PII + non-inclusive language
├── docs/
│   ├── onboarding.md         # Markdown doc with PII examples
│   └── legacy-api.md         # Legacy API doc with non-inclusive terminology
├── terraform/
│   └── main.tf               # Terraform with PII in variables
└── tests/
    ├── test_users.py         # Test fixtures with PII
    └── test_data.json        # JSON test data with PII
```

## Usage with Vault Radar

```bash
# Scan this repository
vault-radar scan repo --repo-url https://github.com/your-org/vault-radar-pii-sample

# Or scan the local directory
vault-radar scan dir --path ./vault-radar-pii-sample
```

> **Note:** All PII in this repository is **fictional and synthetically generated**. It does not correspond to any real individuals.
