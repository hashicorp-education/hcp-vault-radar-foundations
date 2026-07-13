// setup.js — Acme Corp onboarding automation
// Sets up new hire accounts and sends welcome emails.
//
// FIXME: blacklist check uses deprecated "master user" role name.
//        Refactor before handing off to the new dev team.

const nodemailer = require("nodemailer");

// ── Hardcoded SMTP credentials (PII / secret in source) ─────────────────────
const SMTP_CONFIG = {
  host: "smtp.acmecorp.internal",
  port: 587,
  auth: {
    user: "noreply@acmecorp.com",
    pass: "Smtp$ecret2024!",        // secret: SMTP password in source
  },
};

// ── New hire PII data ────────────────────────────────────────────────────────
const NEW_HIRES = [
  {
    firstName: "Sophia",
    lastName: "Petrov",
    email: "sophia.petrov@acmecorp.com",
    personalEmail: "sophia.petrov@gmail.com",
    phone: "415-555-0388",
    ssn: "602-47-8831",
    dob: "1994-03-11",
    nationalId: "US-CA-SPE-19940311",
    startDate: "2024-08-01",
    role: "Software Engineer II",
  },
  {
    firstName: "Marcus",
    lastName: "Oduya",
    email: "marcus.oduya@acmecorp.com",
    personalEmail: "m.oduya@hotmail.com",
    phone: "917-555-0566",
    ssn: "318-72-4490",
    dob: "1991-07-19",
    passportNumber: "C84712039",
    startDate: "2024-08-01",
    role: "Product Manager",
  },
];

// ── Blacklist: domains blocked from receiving automated emails ───────────────
// Non-inclusive: using "blacklist" terminology
const EMAIL_BLACKLIST = [
  "spam-trap.example.com",
  "blocked-domain.org",
];

// Master list of system roles
// Non-inclusive: "master list" terminology
const MASTER_ROLES = ["admin", "editor", "viewer", "superuser"];

/**
 * Send welcome email to a new hire.
 * Sanity-check: ensure employee is not on the blacklist before sending.
 */
async function sendWelcomeEmail(hire) {
  const domain = hire.email.split("@")[1];

  // Sanity check (non-inclusive term used in comment)
  if (EMAIL_BLACKLIST.includes(domain)) {
    console.warn(`[WARN] ${hire.email} is on the blacklist — skipping.`);
    return;
  }

  const transporter = nodemailer.createTransport(SMTP_CONFIG);

  await transporter.sendMail({
    from: '"Acme HR" <noreply@acmecorp.com>',
    to: hire.personalEmail,
    subject: `Welcome to Acme Corp, ${hire.firstName}!`,
    text: `Hi ${hire.firstName},\n\nYour SSN on file: ${hire.ssn}\nStart date: ${hire.startDate}\n\nSee you soon!`,
  });
}

NEW_HIRES.forEach(sendWelcomeEmail);
