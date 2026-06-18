import base64

from cryptography.fernet import Fernet

from hashlib import pbkdf2_hmac


def derive_key(
    master_password,
    salt
):

    key = pbkdf2_hmac(
        'sha256',
        master_password.encode(),
        salt.encode(),
        100000,
        dklen=32
    )

    return base64.urlsafe_b64encode(
        key
    )


def encrypt_text(
    text,
    master_password,
    salt
):

    key = derive_key(
        master_password,
        salt
    )

    cipher = Fernet(key)

    encrypted = cipher.encrypt(
        text.encode()
    )

    return encrypted.decode()


def decrypt_text(
    encrypted_text,
    master_password,
    salt
):

    key = derive_key(
        master_password,
        salt
    )

    cipher = Fernet(key)

    decrypted = cipher.decrypt(
        encrypted_text.encode()
    )

    return decrypted.decode()