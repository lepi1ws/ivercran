FROM python:3.10-slim

WORKDIR /app

RUN pip install --no-cache-dir flask

RUN echo 'from flask import Flask, jsonify, request' > app.py && \
    echo 'app = Flask(__name__)' >> app.py && \
    echo '@app.route("/")' >> app.py && \
    echo 'def home():' >> app.py && \
    echo '    return "<h1>Ivercran Optimizacija Rezanja je aktivna!</h1><p>Server uspjesno radi.</p>"' >> app.py && \
    echo '@app.route("/izracun", methods=["POST"])' >> app.py && \
    echo 'def izracun():' >> app.py && \
    echo '    data = request.get_json() or {}' >> app.py && \
    echo '    return jsonify({"status": "ok", "poruka": "Konfiguracija primljena", "podaci": data})' >> app.py && \
    echo 'if __name__ == "__main__":' >> app.py && \
    echo '    app.run(host="0.0.0.0", port=10000)' >> app.py

EXPOSE 10000

CMD ["python", "app.py"]

