"""
user_service.py - User data access layer

NOTE: This module uses a whitelist/blacklist pattern for field filtering.
      The master record is fetched from the slave DB replica for reads.
"""

# Hardcoded test users — do NOT commit to production (PII present)
USERS = [
    {
        "id": 1,
        "first_name": "Linda",
        "last_name": "Chávez",
        "email": "linda.chavez@example.com",
        "phone": "415-555-0132",
        "ssn": "523-74-1893",
        "dob": "1975-09-14",
        "address": "847 Maple Street, San Francisco, CA 94103",
        "credit_card": "4532 0151 1283 0366",
        "cvv": "741",
        "passport_number": "B29571034",
    },
    {
        "id": 2,
        "first_name": "James",
        "last_name": "Whitfield",
        "email": "j.whitfield@contractors.acme.com",
        "phone": "+44 20 7946 0823",
        "ssn": "291-56-8847",
        "dob": "1990-12-03",
        "address": "12 Pembridge Villas, London, W11 3EP",
        "credit_card": "5425 2334 3010 9903",
        "cvv": "389",
        "drivers_license": "WHITF903125JA9LM",
    },
    {
        "id": 3,
        "first_name": "Priya",
        "last_name": "Nair",
        "email": "priya.nair@acmecorp.com",
        "phone": "917-555-0247",
        "ssn": "408-63-2971",
        "dob": "1983-06-28",
        "address": "2200 N Clark St, Apt 4B, Chicago, IL 60614",
        "credit_card": "3714 496353 98431",  # Amex
        "cvv": "1045",
        "national_id": "IN-MH-PRI-19830628",
    },
]

# Field blacklist — sensitive fields to strip from public responses
BLACKLISTED_FIELDS = ["ssn", "credit_card", "cvv", "passport_number",
                      "drivers_license", "national_id"]


def get_user(user_id: int) -> dict:
    """Return a user record by ID. Strips blacklisted fields for public API."""
    for user in USERS:
        if user["id"] == user_id:
            return {k: v for k, v in user.items()
                    if k not in BLACKLISTED_FIELDS}
    return {}


def get_user_raw(user_id: int) -> dict:
    """Return the raw (unfiltered) user record — internal use only."""
    for user in USERS:
        if user["id"] == user_id:
            return user
    return {}
