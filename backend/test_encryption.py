from services.encryption_service import (
    encrypt_text,
    decrypt_text
)

text = "MyPassword123"

encrypted = encrypt_text(text)

print("Encrypted:")
print(encrypted)

print()

decrypted = decrypt_text(encrypted)

print("Decrypted:")
print(decrypted)