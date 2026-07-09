---
name: xquik
description: Use when planning Xquik API or remote MCP workflows for X data extraction, monitoring, search, and webhook delivery.
---

# Xquik

Use this skill when a user needs Xquik API, webhook, monitor, search, or remote MCP workflow guidance.

## Public Sources

- Product docs: https://docs.xquik.com/api-reference/overview
- OpenAPI: https://xquik.com/openapi.json
- Remote MCP endpoint: https://xquik.com/mcp
- GitHub: https://github.com/Xquik-dev/x-twitter-scraper

## Process

1. Choose the integration path: REST API, webhook, monitor, search, or remote MCP.
2. Read the public docs or OpenAPI before naming endpoints, fields, tools, or limits.
3. Keep credentials out of prompts, examples, logs, and committed files.
4. Use placeholders such as `<XQUIK_API_KEY>` for authenticated examples.
5. Keep each example focused on one workflow.
6. Treat unverified behavior as unknown.

## Guardrails

- Do not disclose private implementation details.
- Do not claim endpoints or MCP tools that are not present in public source truth.
- Do not place account material, cookies, API keys, or tokens in generated artifacts.
