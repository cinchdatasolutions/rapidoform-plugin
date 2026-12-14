# RapidoForm Official AI Plugin, MCP Server & Agent Skills

[![Website](https://img.shields.io/badge/RapidoForm-rapidoform.com-028489?style=flat-square)](https://www.rapidoform.com)
[![MCP Endpoint](https://img.shields.io/badge/MCP-Streamable%20HTTP%20%7C%20OAuth%202.1-14B8A6?style=flat-square)](https://www.rapidoform.com/mcp)
[![Tools](https://img.shields.io/badge/MCP%20Tools-49%20Tools-0F766E?style=flat-square)](#49-mcp-tools-overview)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue?style=flat-square)](LICENSE)

Build conversational forms, surveys, quizzes, and polls, analyze responses & NPS, organize CRM contacts, customize brand themes, automate email/Slack/webhook workflows, and embed forms directly from **ChatGPT, Claude, Claude Code, OpenAI Codex, Cursor, Windsurf, VS Code, and Google Antigravity**.

> **Live Remote MCP Server (Zero Local Setup):** `https://www.rapidoform.com/be/mcp`
> Uses OAuth 2.1 with S256 PKCE & Dynamic Client Registration — no API keys to paste or rotate.

---

## Quick Install

### Claude Code (Plugin Marketplace)
```bash
/plugin marketplace add cinchdatasolutions/rapidoform-plugin
/plugin install rapidoform@rapidoform
```
Or add the remote MCP server directly:
```bash
claude mcp add --transport http rapidoform https://www.rapidoform.com/be/mcp
```

### OpenAI Codex (Plugin Marketplace)
```bash
codex plugin marketplace add cinchdatasolutions/rapidoform-plugin
codex plugin add rapidoform@rapidoform
```

### Open Agent Skills CLI (`skills.sh` — Claude Code, Codex, Cursor, Copilot, Gemini CLI, Antigravity, & more)
```bash
npx skills add cinchdatasolutions/rapidoform-plugin
```

### ChatGPT & Claude Web / Desktop (Remote MCP Connector)
Add a custom remote MCP connector pointing to:
```text
https://www.rapidoform.com/be/mcp
```
Choose **OAuth**, sign in to your [RapidoForm](https://www.rapidoform.com) account, and choose the exact workspace permissions you want to grant. Manage or revoke access anytime in **Settings → AI connections**.

### Cursor / Windsurf / VS Code / Generic MCP Clients
Add to your MCP config (`mcp.json` / `.mcp.json`):
```json
{
  "mcpServers": {
    "rapidoform": {
      "type": "http",
      "url": "https://www.rapidoform.com/be/mcp"
    }
  }
}
```

---

## 6 Included Agent Skills

| Skill | What It Teaches Your AI Agent |
| --- | --- |
| **`rapidoform-form-builder`** | Discover question schemas, create drafts, add/edit/reorder/localize questions, manage isolated live-form revisions, and safely publish after review |
| **`rapidoform-response-analytics`** | Run bounded server-side funnel stats, NPS, numeric aggregates, rankings, time-series trends, and prompt-injection-safe feedback synthesis |
| **`rapidoform-contacts-crm`** | Manage contacts, custom properties, static/dynamic lists, bulk upserts (per-item outcomes), and form-to-contact sync while preserving consent |
| **`rapidoform-automations`** | Design, validate, pause, edit, activate, and monitor ordered email, team email, Slack, webhook, and delay workflows |
| **`rapidoform-themes`** | Browse workspace & gallery themes, safely copy-before-edit to avoid breaking live forms, and stage custom brand styling |
| **`rapidoform-embed`** | Embed published forms via `<RORSurveyToolWidget>` (`inline`, `popup`, `sidedrawer`) or responsive `<iframe>` in HTML, React, Next.js, Shopify, Wix, WordPress, Squarespace, and Webflow |

---

## 49 MCP Tools Overview

RapidoForm's remote Streamable HTTP MCP server exposes **49 workspace-scoped tools** across 5 domains:

| Domain | Tools |
| --- | --- |
| **Forms & Draft Revisions (14)** | `account_info`, `form_schema`, `list_forms`, `get_form`, `create_form`, `add_questions`, `update_questions`, `delete_questions`, `reorder_questions`, `update_form_settings`, `duplicate_form`, `discard_form_draft`, `publish_form`, `delete_form` |
| **Themes & Branding (5)** | `list_themes`, `get_theme`, `create_theme`, `update_theme`, `apply_form_theme` |
| **Responses, Stats & Insights (6)** | `list_responses`, `form_statistics`, `insights_schema`, `aggregate_responses`, `rank_responses`, `response_timeseries` |
| **Contacts & Lists CRM (17)** | `list_contacts`, `get_contact`, `upsert_contact`, `bulk_upsert_contacts`, `update_contact`, `delete_contact`, `list_contact_lists`, `get_contact_list`, `create_contact_list`, `update_contact_list`, `delete_contact_list`, `contact_properties`, `create_custom_contact_properties`, `delete_custom_contact_property`, `get_form_contact_mapping`, `map_form_contacts`, `delete_form_contact_mapping` |
| **Automations (7)** | `list_automations`, `get_automation`, `create_automation_draft`, `update_automation`, `publish_automation`, `pause_automation`, `automation_metrics` |

---

## Enterprise-Grade Security & Guardrails

- **OAuth 2.1 + Mandatory S256 PKCE:** Dynamic Client Registration (`/.well-known/oauth-authorization-server/be`), RFC 9728 Protected Resource Metadata (`/.well-known/oauth-protected-resource/be/mcp`), rotating refresh tokens with replay protection, and instant revocation.
- **9 Granular Scopes:** `forms:read`, `forms:write`, `forms:publish`, `responses:read`, `contacts:read`, `contacts:write`, `automations:read`, `automations:write`, `automations:publish`.
- **Safe Live-Form Revisions:** Assistant edits to live forms are stored in separate draft revisions (`Settings → AI connections → Review unpublished assistant drafts`) until explicitly published — live respondents are never disrupted mid-edit.
- **Explicit Confirmation Gates:** Publishing forms, activating/pausing automations, updating shared themes, and destructive deletions require `confirm: true` and explicit user approval.
- **Role & Plan Enforcement:** Owner/Admin roles can authorize writes; Member/read-only accounts are restricted to read scopes.

---

## Try These Prompts

- *"Create a customer onboarding survey draft in RapidoForm with role, primary goal, team size, and a welcome screen."*
- *"Pull completion rates, NPS score, and top 5 feature requests from my Q4 Product Feedback form."*
- *"Map the email, name, and company fields from my Waitlist form to RapidoForm Contacts and add a dynamic VIP list."*
- *"Draft a post-submission automation that sends a Slack alert to our team, waits 1 day, and sends a follow-up email."*
- *"Embed my published RapidoForm survey inline inside this Next.js page with clean mobile responsiveness."*

---

## Links & Support

- **RapidoForm:** https://www.rapidoform.com
- **MCP Setup & FAQ:** https://www.rapidoform.com/mcp
- **Help Center:** https://www.rapidoform.com/help
- **Privacy Policy:** https://www.rapidoform.com/privacy
- **Terms of Service:** https://www.rapidoform.com/termsandconditions
