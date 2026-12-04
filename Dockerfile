# Prototype only: pinned upstream, private loopback router and separate persistent DB.
FROM node:22-bookworm
RUN apt-get update && apt-get install -y --no-install-recommends python3 python3-venv python3-pip git ca-certificates build-essential unzip && rm -rf /var/lib/apt/lists/*
RUN git clone https://github.com/tashfeenahmed/freellmapi.git /opt/freellmapi && \
    cd /opt/freellmapi && git checkout 1301f37289f5fbe87c8be4df9f1dd1f55a1ab592 && \
    npm ci --no-audit --no-fund && npm run build && npm cache clean --force
WORKDIR /app
COPY lou-source.zip /tmp/lou-source.zip
RUN unzip -q /tmp/lou-source.zip -d /app && rm /tmp/lou-source.zip && \
    python3 -m venv /opt/lou-venv && /opt/lou-venv/bin/pip install --no-cache-dir -r requirements.txt
ENV PYTHONUNBUFFERED=1
CMD ["/opt/lou-venv/bin/python", "deploy/start_combined.py"]
