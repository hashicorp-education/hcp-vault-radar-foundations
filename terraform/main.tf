terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# ── Variables with PII defaults (for demo/dev environments) ─────────────────

variable "db_master_password" {
  description = "Master DB password — do not commit to source control"
  type        = string
  default     = "Tr0ub4dor&3"    # secret: hardcoded password
  sensitive   = true
}

variable "admin_email" {
  description = "Primary admin contact email (PII)"
  type        = string
  default     = "robert.flanagan@acmecorp.com"
}

variable "admin_phone" {
  description = "Admin phone number for alerts (PII)"
  type        = string
  default     = "312-555-0099"
}

# ── RDS Instance (master/slave topology) ────────────────────────────────────
# Non-inclusive: using "master" identifier in resource names

resource "aws_db_instance" "master" {
  identifier         = "acme-db-master"
  engine             = "postgres"
  engine_version     = "15.4"
  instance_class     = "db.t3.medium"
  allocated_storage  = 20
  db_name            = "acme_production"
  username           = "app_user"
  password           = var.db_master_password
  skip_final_snapshot = true

  tags = {
    Name        = "acme-db-master"
    Role        = "master"             # non-inclusive tag value
    Environment = "production"
    DBA         = "michael.torres@acmecorp.com"   # PII: email in tag
  }
}

resource "aws_db_instance" "slave" {
  identifier          = "acme-db-slave-01"
  replicate_source_db = aws_db_instance.master.identifier
  instance_class      = "db.t3.medium"
  skip_final_snapshot = true

  tags = {
    Name = "acme-db-slave-01"
    Role = "slave"                    # non-inclusive tag value
  }
}

# ── IAM User for admin (PII in description) ──────────────────────────────────
resource "aws_iam_user" "admin" {
  name = "rflanagan"
  path = "/admins/"

  tags = {
    FullName  = "Robert Flanagan"
    Email     = "robert.flanagan@acmecorp.com"
    Phone     = "312-555-0099"
    SSN       = "501-88-3347"           # PII: SSN in Terraform tag — never do this
    EmployeeID = "EMP-00291"
  }
}

# ── Security Group — IP whitelist ─────────────────────────────────────────────
# Non-inclusive: using "whitelist" comment language
resource "aws_security_group" "admin_whitelist" {
  name        = "admin-ip-whitelist"
  description = "Whitelisted IPs for admin panel access"

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["192.168.1.100/32", "10.0.0.55/32", "203.0.113.42/32"]
    description = "Whitelisted admin IPs"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
