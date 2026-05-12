Add streaming support to a Claude API call in the current project.

1. Detect the project language (Python or TypeScript) from existing files.
2. Locate the existing Anthropic client initialization or create one.
3. Generate a streaming example appropriate for the detected language:

**Python:**
```python
import anthropic

client = anthropic.Anthropic()

with client.messages.stream(
    model="claude-sonnet-4-6",
    max_tokens=1024,
    messages=[{"role": "user", "content": "$ARGUMENTS"}]
) as stream:
    for text in stream.text_stream:
        print(text, end="", flush=True)

final = stream.get_final_message()
print(f"\n\nTokens used: {final.usage.output_tokens}")
```

**TypeScript:**
```typescript
import Anthropic from "@anthropic-ai/sdk";

const client = new Anthropic();

const stream = client.messages.stream({
  model: "claude-sonnet-4-6",
  max_tokens: 1024,
  messages: [{ role: "user", content: "$ARGUMENTS" }],
});

for await (const event of stream) {
  if (event.type === "content_block_delta" && event.delta.type === "text_delta") {
    process.stdout.write(event.delta.text);
  }
}

const final = await stream.finalMessage();
console.log(`\n\nTokens used: ${final.usage.output_tokens}`);
```

4. If `$ARGUMENTS` is provided, use it as the prompt. Otherwise use a placeholder.
5. Place the code in an appropriate file and show the user how to run it.
