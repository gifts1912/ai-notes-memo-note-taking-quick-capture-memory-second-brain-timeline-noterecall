# AI Notes, Memo & Second Brain · NoteRecall

AI notes, memo & second brain: quick capture for ideas, reading notes, lab notes and daily plans in one box; AI suggests tags and filing, you confirm. Ask your notes for cited answers from what you wrote. Timeline, local storage, own model.

## MCP configuration

```json
{
  "mcpServers": {
    "noterecall": {
      "command": "npx",
      "args": ["-y", "ai-notes-memo-note-taking-quick-capture-memory-second-brain-timeline-noterecall-mcp@latest", "mcp"]
    }
  }
}
```

Node.js 24 or newer is required. The server runs on this computer and keeps your notes in a local database. Filing suggestions, answers and polish use the model endpoint you configure yourself; only the needed snippets are sent to it.
