Scaffold a tool use agentic loop with the Claude API.

The user may specify tool names/descriptions in $ARGUMENTS (e.g., "get_weather, search_database"). If not specified, scaffold a generic example with a single demo tool.

1. Detect the project language (Python or TypeScript).
2. Generate a tool use example using the **Tool Runner** (recommended, beta):

**Python (using @beta_tool decorator):**
```python
import anthropic
from anthropic import beta_tool

client = anthropic.Anthropic()

@beta_tool
def example_tool(query: str) -> str:
    """A demo tool that processes a query.

    Args:
        query: The input query to process.
    """
    # TODO: implement your tool logic here
    return f"Result for: {query}"

runner = client.beta.messages.tool_runner(
    model="claude-sonnet-4-6",
    max_tokens=4096,
    tools=[example_tool],
    messages=[{"role": "user", "content": "Use the example tool to process: hello world"}],
)

for message in runner:
    for block in message.content:
        if hasattr(block, "text"):
            print(block.text)
```

**TypeScript (using betaZodTool + Zod):**
```typescript
import Anthropic from "@anthropic-ai/sdk";
import { betaZodTool } from "@anthropic-ai/sdk/helpers/beta/zod";
import { z } from "zod";

const client = new Anthropic();

const exampleTool = betaZodTool({
  name: "example_tool",
  description: "A demo tool that processes a query",
  inputSchema: z.object({
    query: z.string().describe("The input query to process"),
  }),
  run: async ({ query }) => {
    // TODO: implement your tool logic here
    return `Result for: ${query}`;
  },
});

const finalMessage = await client.beta.messages.toolRunner({
  model: "claude-sonnet-4-6",
  max_tokens: 4096,
  tools: [exampleTool],
  messages: [{ role: "user", content: "Use the example tool to process: hello world" }],
});

for (const block of finalMessage.content) {
  if (block.type === "text") console.log(block.text);
}
```

3. If the user specified tool names in `$ARGUMENTS`, generate stubs for each.
4. Place the code in an appropriate file and remind the user to implement tool logic.
