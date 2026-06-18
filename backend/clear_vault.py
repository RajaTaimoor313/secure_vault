from database import get_connection

conn = get_connection()

cursor = conn.cursor()

cursor.execute(
    "DELETE FROM vault"
)

conn.commit()
conn.close()

print("Vault Cleared")