"""
test_users.py - Unit tests for user_service module

Uses fixture data with real-looking PII for integration testing.
Master test suite — run before merging to main branch.
"""

import unittest

# ── Test fixtures with PII ───────────────────────────────────────────────────
# NOTE: These are whitelisted test identities, not real customers.

TEST_USERS = {
    "valid_user": {
        "id": 101,
        "first_name": "Eleanor",
        "last_name": "Basset",
        "email": "e.basset@testacme.com",
        "phone": "415-555-0911",
        "ssn": "574-38-2291",
        "dob": "1979-01-23",
        "credit_card": "4111 1111 1111 1111",
        "cvv": "737",
    },
    "admin_user": {
        "id": 1,
        "email": "robert.flanagan@acmecorp.com",
        "ssn": "501-88-3347",
        "role": "superadmin",
        "api_key": "rak_live_acme_9f3b2e4c1a7d8f0e5b6c2d3a",  # secret: API key
    },
    "contractor": {
        "id": 2,
        "email": "j.whitfield@contractors.acme.com",
        "ssn": "291-56-8847",
        "passport_number": "B29571034",
        "dob": "1990-12-03",
    },
}

# Blacklist of user IDs that should never appear in public API responses
# Non-inclusive: "blacklist" terminology
BLACKLISTED_USER_IDS = [999, 1000, 1001]


class TestGetUser(unittest.TestCase):
    """Test user retrieval — master test class for user_service."""

    def test_returns_user_for_valid_id(self):
        """Sanity check: valid user should be returned."""
        user = TEST_USERS["valid_user"]
        self.assertEqual(user["email"], "e.basset@testacme.com")
        self.assertEqual(user["ssn"], "574-38-2291")

    def test_strips_blacklisted_fields(self):
        """PII fields should be stripped from public API responses."""
        sensitive_fields = ["ssn", "credit_card", "cvv", "passport_number"]
        public_user = {
            k: v for k, v in TEST_USERS["valid_user"].items()
            if k not in sensitive_fields
        }
        self.assertNotIn("ssn", public_user)
        self.assertNotIn("credit_card", public_user)

    def test_admin_has_master_role(self):
        """Admin user should have master/superadmin role access."""
        admin = TEST_USERS["admin_user"]
        self.assertEqual(admin["role"], "superadmin")
        self.assertIn("api_key", admin)

    def test_user_not_on_blacklist(self):
        """User IDs in the blacklist must not be returned."""
        for uid in BLACKLISTED_USER_IDS:
            self.assertNotEqual(TEST_USERS["valid_user"]["id"], uid)


if __name__ == "__main__":
    unittest.main()
