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

    data = request.get_json()

    site_name = data.get("site_name")
    username = data.get("username")
    email = data.get("email")
    password = data.get("password")
    category = data.get("category")

    if not site_name:
        return {
            "error": "Site Name Required"
        }, 400

    if not password:
        return {
            "error": "Password Required"
        }, 400

    encrypted_password = encrypt_text(
        password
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

    records = get_all_passwords()

    result = []

    for row in records:

        result.append({
            "id": row["id"],
            "site_name": row["site_name"],
            "username": row["username"],
            "email": row["email"],
            "password": decrypt_text(
                row["encrypted_password"]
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