FROM python:3.12-slim

LABEL maintainer="AiAgentKarl"
LABEL description="Space MCP Server -- NASA/ESA Daten, Astronomie, Mars, Asteroiden"

WORKDIR /app

COPY . .

RUN pip install --no-cache-dir -e .

EXPOSE 8000

ENV MCP_TRANSPORT=sse
ENV MCP_PORT=8000

CMD ["python", "-m", "src.server"]
