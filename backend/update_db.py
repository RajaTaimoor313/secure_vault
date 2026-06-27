from database import get_connection

conn = get_connection()

cursor = conn.cursor()

cursor.execute("""
ALTER TABLE users
ADD COLUMN salt TEXT
""")

conn.commit()
conn.close()

print("Salt column added successfully")
