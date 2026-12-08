FROM node:20-alpine

LABEL org.opencontainers.image.title="CondorEdge Financial Intelligence MCP" \
      org.opencontainers.image.description="Lightweight stdio-to-Streamable-HTTP bridge for CondorEdge MCP (https://condoredge.com/ai)" \
      org.opencontainers.image.url="https://condoredge.com/ai" \
      org.opencontainers.image.source="https://github.com/CondorEdge/condoredge-mcp" \
      org.opencontainers.image.licenses="MIT"

ENV CONDOREDGE_MCP_URL="https://condoredge.com/api/mcp"

RUN npm install -g mcp-remote@latest --no-audit --no-fund && npm cache clean --force

ENTRYPOINT ["npx", "-y", "mcp-remote", "https://condoredge.com/api/mcp"]
