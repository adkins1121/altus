Scaffold an AI agent using the Claude Agent SDK.

The Agent SDK is for building agents that need built-in file/web/terminal tools, permissions, and MCP support. Use this when Claude itself needs to discover and access files, browse the web, or run shell commands.

If `$ARGUMENTS` describes a specific agent purpose (e.g., "code reviewer", "file summarizer"), tailor the scaffold to that purpose. Otherwise, create a general-purpose agent.

1. Detect the project language (Python or TypeScript).
2. Install the Agent SDK if not present:
   - Python: `pip install claude-agent-sdk`
   - TypeScript: `npm install @anthropic-ai/claude-agent-sdk`

**Python scaffold:**
```python
import anyio
from claude_agent_sdk import query, ClaudeAgentOptions, ResultMessage

async def main():
    prompt = "$ARGUMENTS" if "$ARGUMENTS" else "Explain what this repository does"

    async for message in query(
        prompt=prompt,
        options=ClaudeAgentOptions(
            cwd=".",
            allowed_tools=["Read", "Glob", "Grep"],
            permission_mode="default",
            max_turns=10,
        )
    ):
        if isinstance(message, ResultMessage):
            print(message.result)

anyio.run(main)
```

**TypeScript scaffold:**
```typescript
import { query } from "@anthropic-ai/claude-agent-sdk";

const prompt = "$ARGUMENTS" || "Explain what this repository does";

for await (const message of query({
  prompt,
  options: {
    cwd: process.cwd(),
    allowedTools: ["Read", "Glob", "Grep"],
    permissionMode: "default",
    maxTurns: 10,
  },
})) {
  if ("result" in message) {
    console.log(message.result);
  }
}
```

3. Save to an appropriate file (e.g., `agent.py` or `agent.ts`).
4. Tell the user which tools are available and suggest expanding `allowed_tools`/`allowedTools` based on their use case.
