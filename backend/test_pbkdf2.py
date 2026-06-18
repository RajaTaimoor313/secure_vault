from services.encryption_service import (
    encrypt_text,
    decrypt_text
)

master_password = "Taimoor@123"

salt = "abc123xyz"

encrypted = encrypt_text(
    "MyPassword123",
    master_password,
    salt
)

print(encrypted)

decrypted = decrypt_text(
    encrypted,
    master_password,
    salt
)

print(decrypted)