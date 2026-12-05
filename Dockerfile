FROM python:3.12-slim

WORKDIR /box

COPY box.py hints.txt ./
COPY locks/ ./locks/

RUN chmod -R a+rX /box

USER nobody

CMD ["python3", "box.py"]
