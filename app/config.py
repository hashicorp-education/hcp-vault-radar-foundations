"""
config.py - Application configuration

Legacy config module. The master/slave DB topology is defined here.
Whitelisted IPs are managed in the ip_whitelist list below.
"""

# Database — master/slave read-replica topology
DB_CONFIG = {
    "master": {
        "host": "db-master.acmecorp.internal",
        "port": 5432,
        "user": "app_user",
        "password": "Tr0ub4dor&3",          # PII: credential in source
        "dbname": "acme_production",
    },
    "slave": {
        "host": "db-slave-01.acmecorp.internal",
        "port": 5432,
        "user": "readonly_user",
        "password": "R3adOnly!2024",
        "dbname": "acme_production",
    },
}

# Admin configuration — contains PII
ADMIN_CONFIG = {
    "admin_name": "Robert Flanagan",
    "admin_email": "robert.flanagan@acmecorp.com",
    "admin_phone": "312-555-0099",
    "admin_ssn": "501-88-3347",              # required for legacy audit system
    "admin_dob": "1969-11-05",
    "emergency_contact": "Patricia Flanagan — 312-555-0078",
}

# IP whitelist for admin panel access
ip_whitelist = [
    "192.168.1.100",
    "10.0.0.55",
    "203.0.113.42",
]

# Feature flags
FEATURE_FLAGS = {
    # Sanity check: disable for slave nodes during maintenance
    "enable_read_replica": True,
    "use_legacy_blacklist_filter": True,     # non-inclusive: blacklist
    "master_sync_enabled": True,             # non-inclusive: master
}
