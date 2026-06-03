# Connect Apps Plugin

This plugin provides skills for building LLM-powered applications with the Anthropic Claude API. Use the slash commands below to scaffold common integration patterns.

## Available Commands

- `/anthropic-setup` — Scaffold a new project with the Anthropic SDK installed and a basic client initialized
- `/anthropic-stream` — Add streaming support to a Claude API call
- `/anthropic-tool-use` — Scaffold a tool use loop (agentic pattern) with the Claude API
- `/anthropic-agent` — Scaffold an agent using the Claude Agent SDK
- `/anthropic-structured-output` — Add structured JSON output parsing with Pydantic/Zod

## Defaults

When generating code with these commands:
- Always use model `claude-sonnet-4-6` unless the user requests otherwise
- Use `thinking: {type: "adaptive"}` for anything non-trivial
- Default to streaming for long-running requests
- Read the `ANTHROPIC_API_KEY` from environment variables — never hardcode keys
- Use the language detected from the project (Python or TypeScript)
