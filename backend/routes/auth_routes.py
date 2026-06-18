from flask import Blueprint, request

from database import get_connection

from services.auth_service import (
    hash_password,
    verify_password,
    generate_salt
)

from services.session_service import (
    create_session
)

auth_bp = Blueprint(
    'auth',
    __name__
)


@auth_bp.route("/test")
def test():
    return {
        "message": "Auth Route Working"
    }


@auth_bp.route(
    "/create-master-password",
    methods=["POST"]
)
def create_master_password():

    data = request.get_json()

    password = data.get("password")

    if not password:
        return {
            "error": "Password Required"
        }, 400

    conn = get_connection()

    cursor = conn.cursor()

    cursor.execute(
        "SELECT * FROM users LIMIT 1"
    )

    existing_user = cursor.fetchone()

    if existing_user:
        conn.close()

        return {
            "error": "Master Password Already Exists"
        }, 400

    hashed_password = hash_password(
        password
    )

    salt = generate_salt()

    cursor.execute(
        """
        INSERT INTO users
        (
            master_hash,
            salt
        )
        VALUES
        (
            ?,
            ?
        )
        """,
        (
            hashed_password,
            salt
        )
    )

    conn.commit()
    conn.close()

    return {
        "message": "Master Password Created Successfully"
    }


@auth_bp.route(
    "/master-password-exists",
    methods=["GET"]
)
def master_password_exists():

    conn = get_connection()

    cursor = conn.cursor()

    cursor.execute(
        "SELECT * FROM users LIMIT 1"
    )

    user = cursor.fetchone()

    conn.close()

    return {
        "exists": user is not None
    }


@auth_bp.route(
    "/login",
    methods=["POST"]
)
def login():

    data = request.get_json()

    password = data.get("password")

    if not password:
        return {
            "error": "Password Required"
        }, 400

    conn = get_connection()

    cursor = conn.cursor()

    cursor.execute(
        "SELECT * FROM users LIMIT 1"
    )

    user = cursor.fetchone()

    conn.close()

    if not user:
        return {
            "error": "Master Password Not Found"
        }, 404

    is_valid = verify_password(
        password,
        user["master_hash"]
    )

    if not is_valid:
        return {
            "success": False,
            "message": "Invalid Password"
        }, 401

    create_session(
        password,
        user["salt"]
    )

    return {
        "success": True,
        "message": "Login Successful"
    }