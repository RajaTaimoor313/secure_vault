from flask import Blueprint, request

from models.vault_model import (
    add_password,
    get_all_passwords,
    delete_password
)

from models.log_model import (
    add_log
)

from services.encryption_service import (
    encrypt_text,
    decrypt_text
)

from services.session_service import (
    get_session
)

vault_bp = Blueprint(
    "vault",
    __name__
)


@vault_bp.route("/test")
def test():

    return {
        "message": "Vault Route Working"
    }


@vault_bp.route(
    "/add-password",
    methods=["POST"]
)
def add_new_password():

    session = get_session()

    if not session["master_password"]:
        return {
            "error": "Login Required"
        }, 401

    data = request.get_json()

    site_name = data.get("site_name")
    username = data.get("username")
    email = data.get("email")
    password = data.get("password")
    category = data.get("category")

    encrypted_password = encrypt_text(
        password,
        session["master_password"],
        session["salt"]
    )

    add_password(
        site_name,
        username,
        email,
        encrypted_password,
        category
    )

    add_log(
        f"Password Added: {site_name}"
    )

    return {
        "message": "Password Saved Successfully"
    }


@vault_bp.route(
    "/all-passwords",
    methods=["GET"]
)
def all_passwords():

    session = get_session()

    if not session["master_password"]:
        return {
            "error": "Login Required"
        }, 401

    records = get_all_passwords()

    result = []

    for row in records:

        result.append({
            "id": row["id"],
            "site_name": row["site_name"],
            "username": row["username"],
            "email": row["email"],
            "password": decrypt_text(
                row["encrypted_password"],
                session["master_password"],
                session["salt"]
            ),
            "category": row["category"]
        })

    return result


@vault_bp.route(
    "/delete-password/<int:password_id>",
    methods=["DELETE"]
)
def remove_password(password_id):

    deleted_rows = delete_password(
        password_id
    )

    if deleted_rows == 0:

        return {
            "error": "Password Not Found"
        }, 404

    add_log(
        f"Password Deleted. ID: {password_id}"
    )

    return {
        "message": "Password Deleted Successfully"
    }