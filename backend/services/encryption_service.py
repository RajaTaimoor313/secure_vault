from cryptography.fernet import Fernet
import os


KEY_FILE = "secret.key"


def generate_key():

    if not os.path.exists(KEY_FILE):

        key = Fernet.generate_key()

        with open(KEY_FILE, "wb") as key_file:
            key_file.write(key)


def load_key():

    with open(KEY_FILE, "rb") as key_file:
        return key_file.read()


generate_key()

cipher = Fernet(load_key())


def encrypt_text(text):

    encrypted_text = cipher.encrypt(
        text.encode("utf-8")
    )

    return encrypted_text.decode("utf-8")


def decrypt_text(encrypted_text):

    decrypted_text = cipher.decrypt(
        encrypted_text.encode("utf-8")
    )

    return decrypted_text.decode("utf-8")