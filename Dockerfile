# Retail Chat Agent MCP server — Docker image
# Python 3.12, install from pyproject.toml, run HTTP MCP server
FROM python:3.12-slim

WORKDIR /app

# Install package and production deps (no dev tools)
COPY pyproject.toml .
COPY src/ src/

RUN pip install --no-cache-dir -e .

# Listen on all interfaces so the server is reachable from outside the container
ENV MCP_HOST=0.0.0.0
ENV MCP_PORT=8080

EXPOSE 8080

CMD ["python", "-m", "retail_chat_agent_mcp.server.server"]
