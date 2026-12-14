---
name: rapidoform-embed
description: Embed RapidoForm forms, surveys, and quizzes into websites, HTML pages, React/Next.js apps, WordPress, Shopify, Squarespace, Wix, Webflow, or email using the official RapidoForm widget or iframe embed patterns. Use when a developer asks how to embed, share, or integrate a RapidoForm form into their website or web app.
---

# Embed RapidoForm on Any Website or Web App

Help developers embed published RapidoForm forms cleanly into static HTML, React/Next.js, CMS platforms (WordPress, Shopify, Squarespace, Wix, Webflow, Blogger, Google Sites), or email.

## 1. Confirm the Form ID & Publication State

- If the RapidoForm MCP server is connected, call `list_forms` / `get_form` to verify the exact numeric `surveyId` (`formId`), ensure the form is **published** (draft forms are not publicly fillable), and retrieve the workspace's canonical share URL (which supports custom domains/subdomains if configured).
- Default public form URL format:
  ```text
  https://www.rapidoform.com/sn/navigator?surveyId=<SURVEY_ID>&lang=en
  ```

## 2. Official Widget Embed (Inline, Popup / Popover, or Side Drawer)

For full interactive styling and popup/drawer triggers, use the official `<RORSurveyToolWidget>` web component with RapidoForm's widget CSS and JS bundle:

- `type="inline"` — renders directly inside a page container
- `type="popup"` — renders as a modal/popover overlay
- `type="sidedrawer"` — renders as a slide-in side tab/drawer
- Optional `questionId="<QUESTION_ID>"` — starts on a specific question (useful for audio/video or email-first-question embeds)

```html
<link href="https://www.rapidoform.com/sn/static/css/bundle.css" rel="stylesheet" />

<RORSurveyToolWidget
  type="inline"
  surveyId="YOUR_SURVEY_ID"
  lang="en"
></RORSurveyToolWidget>

<script defer src="https://www.rapidoform.com/sn/static/js/bundle.js"></script>
```

### React / Next.js Integration Notes
- Render `<ror-survey-tool-widget>` or inject the widget element in a client component (`'use client'` in Next.js App Router) and load `https://www.rapidoform.com/sn/static/js/bundle.js` once via `next/script` (`strategy="afterInteractive"`) or a deduplicated `<script>` effect.
- Alternatively, for strict CSP or zero-global-CSS isolation in React/Next.js SPAs, use the responsive `<iframe>` embed below.

## 3. Clean Iframe Embed (Universal — React, Next.js, Shopify, Wix, Squarespace, Webflow)

```html
<iframe
  title="RapidoForm Survey"
  src="https://www.rapidoform.com/sn/navigator?surveyId=YOUR_SURVEY_ID&lang=en"
  width="100%"
  height="600"
  frameborder="0"
  loading="lazy"
  allow="microphone; camera"
  style="border: 0; width: 100%; min-height: 520px;"
></iframe>
```

- Include `allow="microphone; camera"` only when the form uses audio, video, or screen-recording questions.
- Replace `https://www.rapidoform.com` with the workspace's custom domain if configured.

## 4. Verification Checklist Before Finishing

1. Verify the form is published (not Draft/Stopped) and has no stale unpublished MCP revision.
2. Confirm the container has explicit height (for inline iframes) and responsive mobile layout (`width: 100%`).
3. If the developer's site enforces a Content Security Policy (CSP), note that `frame-src https://www.rapidoform.com` (and `script-src` / `style-src` if using the JS widget) must be allowed.
4. Recommend testing one submission and confirming it appears in RapidoForm Responses (or via `list_responses`) and fires any configured contact mappings or automations.
