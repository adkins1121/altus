Add structured JSON output parsing to a Claude API call.

Use this to extract typed data from Claude's responses. If `$ARGUMENTS` describes a schema (e.g., "extract name, email, and plan from user messages"), generate a schema matching that description. Otherwise, use a generic contact extraction example.

1. Detect the project language (Python or TypeScript).
2. Install dependencies if needed:
   - Python: `pip install anthropic pydantic`
   - TypeScript: `npm install @anthropic-ai/sdk zod`

**Python (Pydantic — recommended):**
```python
from pydantic import BaseModel
from typing import List
import anthropic

class ExtractedData(BaseModel):
    # TODO: customize fields based on your use case
    name: str
    email: str
    summary: str
    tags: List[str]

client = anthropic.Anthropic()

response = client.messages.parse(
    model="claude-sonnet-4-6",
    max_tokens=1024,
    messages=[{
        "role": "user",
        "content": "$ARGUMENTS" if "$ARGUMENTS" else "Extract info: Jane Doe (jane@example.com) is interested in the API."
    }],
    output_format=ExtractedData,
)

data = response.parsed_output
print(data.name)
print(data.email)
```

**TypeScript (Zod — recommended):**
```typescript
import Anthropic from "@anthropic-ai/sdk";
import { z } from "zod";
import { zodOutputFormat } from "@anthropic-ai/sdk/helpers/zod";

const ExtractedDataSchema = z.object({
  // TODO: customize fields based on your use case
  name: z.string(),
  email: z.string(),
  summary: z.string(),
  tags: z.array(z.string()),
});

const client = new Anthropic();

const response = await client.messages.parse({
  model: "claude-sonnet-4-6",
  max_tokens: 1024,
  messages: [{
    role: "user",
    content: "$ARGUMENTS" || "Extract info: Jane Doe (jane@example.com) is interested in the API.",
  }],
  output_config: {
    format: zodOutputFormat(ExtractedDataSchema),
  },
});

console.log(response.parsed_output.name);
console.log(response.parsed_output.email);
```

3. If `$ARGUMENTS` describes specific fields, generate a matching schema with appropriate types.
4. Place in an appropriate file and remind the user to customize the schema fields.
