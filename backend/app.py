from flask import Flask
from flask_cors import CORS

from routes.auth_routes import auth_bp
from routes.vault_routes import vault_bp
from routes.logs_routes import logs_bp

app = Flask(__name__)

CORS(app)

app.register_blueprint(
    auth_bp,
    url_prefix="/auth"
)

app.register_blueprint(
    vault_bp,
    url_prefix="/vault"
)

app.register_blueprint(
    logs_bp,
    url_prefix="/logs"
)


@app.route("/")
def home():

    return {
        "message": "Secure Vault Backend Running"
    }


if __name__ == "__main__":
    app.run(debug=True)