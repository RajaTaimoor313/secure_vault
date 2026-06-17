from flask import Blueprint

from models.log_model import (
    get_logs
)

logs_bp = Blueprint(
    "logs",
    __name__
)


@logs_bp.route(
    "/all",
    methods=["GET"]
)
def all_logs():

    logs = get_logs()

    result = []

    for row in logs:

        result.append({
            "id": row["id"],
            "action": row["action"],
            "timestamp": row["timestamp"]
        })

    return result