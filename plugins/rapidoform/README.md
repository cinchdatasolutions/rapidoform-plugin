# RapidoForm Plugin

Connect ChatGPT, Claude, Claude Code, OpenAI Codex, Cursor, and Google Antigravity directly to your **RapidoForm** workspace over OAuth 2.1 and 49 remote MCP tools, paired with 6 curated Agent Skills.

- **Remote MCP Server:** `https://www.rapidoform.com/be/mcp`
- **Setup Guide:** https://www.rapidoform.com/mcp
- **Website:** https://www.rapidoform.com

## Included Skills

1. `rapidoform-form-builder` — Draft, edit, localize, reorder, duplicate, and safely publish forms, surveys, quizzes, and polls.
2. `rapidoform-response-analytics` — Compute completion funnels, NPS scores, numeric averages, rankings, time-series trends, and feedback summaries.
3. `rapidoform-contacts-crm` — Manage contacts, custom properties, static/dynamic lists, bulk upserts, and form-to-contact mappings.
4. `rapidoform-automations` — Build, pause, edit, activate, and monitor email, Slack, webhook, and delay journeys.
5. `rapidoform-themes` — Discover, clone, customize, and safely assign brand themes to form drafts.
6. `rapidoform-embed` — Embed published RapidoForm forms into HTML, React, Next.js, WordPress, Shopify, Wix, Squarespace, and Webflow.

## Security & Control

- OAuth 2.1 Authorization Code + mandatory S256 PKCE with Dynamic Client Registration
- 9 granular scopes (`forms:read`, `forms:write`, `forms:publish`, `responses:read`, `contacts:read`, `contacts:write`, `automations:read`, `automations:write`, `automations:publish`)
- Live-form edits stay in isolated assistant drafts until explicit publication
- Revoke access anytime in RapidoForm **Settings → AI connections**
