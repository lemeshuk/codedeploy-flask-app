from flask import Flask, jsonify

app = Flask(__name__)


@app.route("/")
def home():
    return "Hello from 1g76le5n!"


@app.route("/health")
def health():
    return jsonify({
        "status": "healthy",
        "application": "1g76le5n"
    }), 200


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8000)

