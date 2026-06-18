import bcrypt
import secrets


def hash_password(password):

    salt = bcrypt.gensalt()

    hashed = bcrypt.hashpw(
        password.encode('utf-8'),
        salt
    )

    return hashed.decode('utf-8')


def verify_password(
    password,
    hashed_password
):

    return bcrypt.checkpw(
        password.encode('utf-8'),
        hashed_password.encode('utf-8')
    )


def generate_salt():

    return secrets.token_hex(16)