from database import get_connection


def add_password(
    site_name,
    username,
    email,
    encrypted_password,
    category
):

    conn = get_connection()

    cursor = conn.cursor()

    cursor.execute(
        """
        INSERT INTO vault
        (
            site_name,
            username,
            email,
            encrypted_password,
            category
        )
        VALUES (?, ?, ?, ?, ?)
        """,
        (
            site_name,
            username,
            email,
            encrypted_password,
            category
        )
    )

    conn.commit()
    conn.close()


def get_all_passwords():

    conn = get_connection()

    cursor = conn.cursor()

    cursor.execute(
        """
        SELECT *
        FROM vault
        ORDER BY id DESC
        """
    )

    passwords = cursor.fetchall()

    conn.close()

    return passwords


def delete_password(password_id):

    conn = get_connection()

    cursor = conn.cursor()

    cursor.execute(
        """
        DELETE FROM vault
        WHERE id = ?
        """,
        (password_id,)
    )

    conn.commit()

    deleted_rows = cursor.rowcount

    conn.close()

    return deleted_rows