import os

from flask import Flask

app = Flask(__name__)


@app.get("/")
def home():
    return "py-setup-py (Flask, declared only in setup.py)"


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.environ.get("PORT", 5000)))
