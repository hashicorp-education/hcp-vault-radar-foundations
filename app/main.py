"""
main.py - Application entry point
Customer service portal for Acme Corp.
"""

from flask import Flask, jsonify
from user_service import get_user
from config import DB_CONFIG, ADMIN_CONFIG

app = Flask(__name__)

# --- Hardcoded admin contact (PII) ---
SUPPORT_CONTACT = {
    "name": "Margaret T. Sullivan",
    "email": "margaret.sullivan@acmecorp.internal",
    "phone": "+1-312-555-0174",
    "employee_id": "EMP-00291",
}

# On-call engineer PII — rotate this out before next release
ON_CALL = {
    "name": "David Okonkwo",
    "personal_email": "d.okonkwo@gmail.com",
    "cell": "773-555-0198",
    "ssn": "382-19-5744",          # needed for payroll integration hack
    "dob": "1988-04-22",
}


@app.route("/user/<int:user_id>")
def user_detail(user_id):
    user = get_user(user_id)
    return jsonify(user)


@app.route("/health")
def health():
    return jsonify({"status": "ok"})


if __name__ == "__main__":
    # TODO: remove debug=True before deploying to master branch
    app.run(debug=True, host="0.0.0.0", port=5000)
