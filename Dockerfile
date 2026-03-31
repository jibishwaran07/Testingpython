FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && \
    apt install -y python3 python3-pip git && \
    apt clean

WORKDIR /app

# ✅ Clone your repo into /app
RUN git clone https://github.com/jibishwaran07/Testingpython.git /app

# ✅ Run Python Script
CMD ["python3", "app.py"]
