FROM node:24-alpine

WORKDIR /app

RUN npm install -g ai-notes-memo-note-taking-quick-capture-memory-second-brain-timeline-noterecall-mcp@latest

ENTRYPOINT ["noterecall", "mcp"]
