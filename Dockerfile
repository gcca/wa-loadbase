FROM python:3.13-slim

WORKDIR /app

COPY . .

RUN python3 -m venv /venv \
    && . /venv/bin/activate \
    && pip install --upgrade pip \
    && pip install -r requirements.txt

EXPOSE 8089

CMD ["/venv/bin/locust"]
