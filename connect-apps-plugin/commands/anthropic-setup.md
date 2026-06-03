Set up a new project with the Anthropic Claude API.

1. Detect the project language (Python or TypeScript) from existing files.
2. Install the Anthropic SDK if not already present:
   - Python: `pip install anthropic` (add to requirements.txt or pyproject.toml)
   - TypeScript: `npm install @anthropic-ai/sdk`
3. Create a minimal client initialization file (e.g., `client.py` or `client.ts`) with:
   - Import of the Anthropic SDK
   - Client initialized from the `ANTHROPIC_API_KEY` environment variable
   - A simple test call to `claude-sonnet-4-6` that prints the response
4. Add a `.env.example` file with `ANTHROPIC_API_KEY=your-key-here` if one doesn't already exist.
5. Ensure `.env` is in `.gitignore`.

Show the user what files were created and remind them to set `ANTHROPIC_API_KEY` in their environment.
