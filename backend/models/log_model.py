from database import get_connection


def add_log(action):

    conn = get_connection()

    cursor = conn.cursor()

    cursor.execute(
        """
        INSERT INTO logs
        (
            action,
            timestamp
        )
        VALUES
        (
            ?,
            datetime('now')
        )
        """,
        (action,)
    )

    conn.commit()
    conn.close()


def get_logs():

    conn = get_connection()

    cursor = conn.cursor()

    cursor.execute(
        """
        SELECT *
        FROM logs
        ORDER BY id DESC
        """
    )

    logs = cursor.fetchall()

    conn.close()

    return logs