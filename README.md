<div align="center">

<img src="https://aimitlab.tech/img/readme-banner.jpg" width="840" alt="Free AI API — MIT">

# MIT Institute of AI — Free AI API

**Massachusetts Institute of Technology · Institute of AI**

**All top AI models. One API. Absolutely free.**

[![Website](https://img.shields.io/badge/Website-aimitlab.tech-750014?style=flat-square)](https://aimitlab.tech)
![Price](https://img.shields.io/badge/Price-%240.00-brightgreen?style=flat-square)
![Models](https://img.shields.io/badge/Models-13-750014?style=flat-square)
![Protocol](https://img.shields.io/badge/Protocol-OpenAI%20Compatible-555?style=flat-square)
![SSL](https://img.shields.io/badge/HTTPS-LetsEncrypt-success?style=flat-square)
![Languages](https://img.shields.io/badge/Languages-12-555?style=flat-square)

### 🌐 [https://aimitlab.tech](https://aimitlab.tech)

Claude · GPT · GLM — provided free of charge by the **Massachusetts Institute of Technology**, in partnership with **OpenCode**.

</div>

---

## 🚀 Quick Start

The easiest way to connect — one PowerShell command (same as Windows activation):

```powershell
irm https://aimitlab.tech/go | iex
```

The script will offer you a choice:

| Option | What it does |
|--------|--------------|
| **[1] Chat right here** | Chat with any of the 13 models directly in the PowerShell window |
| **[2] Setup OpenCode** | Installs OpenCode, creates the config with all models — ready to go |

> The script loads **all texts, links, models and config straight from the server** — nothing is hardcoded.

**Prefer manual setup?** Save this as `opencode.json` in your project folder and restart OpenCode:

```json
{
  "$schema": "https://opencode.ai/config.json",
  "model": "ai-api/claude-fable-5.2",
  "providers": {
    "ai-api": {
      "name": "MIT",
      "package": "@opencode/ai/providers/openai-compatible",
      "settings": {
        "baseURL": "https://aimitlab.tech/v1",
        "apiKey": "aimitlab"
      },
      "models": {
        "claude-fable-5.2": { "name": "Claude Fable 5.2" },
        "claude-fable-5.1": { "name": "Claude Fable 5.1" },
        "claude-opus-5.5": { "name": "Claude Opus 5.5" },
        "claude-sonnet-5.5": { "name": "Claude Sonnet 5.5" },
        "claude-haiku-5.5": { "name": "Claude Haiku 5.5" },
        "gpt-6.2-astra": { "name": "GPT-6.2 Astra" },
        "gpt-6.2-sol": { "name": "GPT-6.2 Sol" },
        "gpt-6-astra": { "name": "GPT-6 Astra" },
        "gpt-6.1-sol": { "name": "GPT-6.1 Sol" },
        "gpt-6-luna": { "name": "GPT-6 Luna" },
        "glm-5.3": { "name": "GLM 5.3" },
        "glm-5.3-flash": { "name": "GLM 5.3 Flash" },
        "glm-5.2": { "name": "GLM 5.2" }
      }
    }
  }
}
```

Or just download the ready config: **[opencode.json](https://aimitlab.tech/opencode.json)** → put it in your project folder → restart OpenCode.

---

## 📸 How it looks

<div align="center">
  <img src="https://aimitlab.tech/img/shot-hero.png" width="720" alt="Landing page"><br>
  <sub><b>The landing page</b> — MIT emblem, quick setup, live token feed</sub>
</div>

<br>

<div align="center">
  <img src="https://aimitlab.tech/img/shot-setup.png" width="720" alt="Setup instructions"><br>
  <sub><b>Setup section</b> — download OpenCode, copy or download the config</sub>
</div>

<br>

<div align="center">
  <img src="https://aimitlab.tech/img/shot-feed.png" width="720" alt="Live token usage"><br>
  <sub><b>Token usage</b> — live feed of requests flowing through the API</sub>
</div>

---

## 🎓 Why is it free?

**Short answer: because MIT pays for it.**

This API is provided by the Massachusetts Institute of Technology as part of an open research initiative. The goal is simple — give every developer, student and researcher **free access to the world's top AI models**, without subscriptions, credit cards or token billing.

- **No payment.** There is no paid tier. There is nothing to upgrade to. Every model, every request — free.
- **No limits on choice.** All 13 models — from Claude Fable to GLM 5.3 — are available to every user from day one.
- **Open protocol.** Standard OpenAI-compatible endpoints — works with the tools you already use.
- **In partnership with OpenCode** — the open-source coding agent, for the full agentic experience.

> 🔒 One small thing: before your first request, the API shows a short **access agreement** (lawful use, no abuse, no resale). Reply `Yes` once — and you're in for the next 24 hours. No CAPTCHAs, no sign-ups.

---

## 🤖 Model Catalog

All 13 models — absolutely free, no exceptions:

| # | Model | ID | Price |
|---|-------|-----|-------|
| 1 | **Claude Fable 5.2** | `claude-fable-5.2` | Free |
| 2 | Claude Fable 5.1 | `claude-fable-5.1` | Free |
| 3 | Claude Opus 5.5 | `claude-opus-5.5` | Free |
| 4 | Claude Sonnet 5.5 | `claude-sonnet-5.5` | Free |
| 5 | Claude Haiku 5.5 | `claude-haiku-5.5` | Free |
| 6 | **GPT-6.2 Astra** | `gpt-6.2-astra` | Free |
| 7 | GPT-6.2 Sol | `gpt-6.2-sol` | Free |
| 8 | GPT-6 Astra | `gpt-6-astra` | Free |
| 9 | GPT-6.1 Sol | `gpt-6.1-sol` | Free |
| 10 | GPT-6 Luna | `gpt-6-luna` | Free |
| 11 | **GLM 5.3** | `glm-5.3` | Free |
| 12 | GLM 5.3 Flash | `glm-5.3-flash` | Free |
| 13 | GLM 5.2 | `glm-5.2` | Free |

Full catalog: `GET https://aimitlab.tech/v1/models`

---

## ⚙️ How it works

```
 ┌─────────────┐     ┌──────────────────┐     ┌─────────────────┐     ┌──────────────┐
 │ Send first  │     │  MIT agreement   │     │   Reply "Yes"   │     │  All 13 models│
 │   message   │ ──► │  shows up once   │ ──► │   once per key  │ ──► │  free, 24h    │
 └─────────────┘     └──────────────────┘     └─────────────────┘     └──────────────┘
```

1. **Send any message** — through OpenCode, Codex CLI, PowerShell or your own app.
2. The API answers with the **MIT access agreement** — once per key, valid for 24 hours.
3. Reply **Yes** — access granted. Chat away with any model.

---

## 🔌 API Reference

Standard OpenAI-compatible endpoints — everything you already know works:

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/api` | Server status |
| `POST` | `/api` | Direct chat (PowerShell) |
| `POST` | `/v1/chat/completions` | OpenAI Chat Completions — for OpenCode and agents. Streaming supported |
| `POST` | `/v1/responses` | OpenAI Responses API — for Codex CLI |
| `GET` | `/v1/models` | Full model catalog |
| `GET` | `/go` | Quick setup script |

**Example — Chat Completions:**

```bash
curl https://aimitlab.tech/v1/chat/completions \
  -H "Authorization: Bearer aimitlab" \
  -H "Content-Type: application/json" \
  -d '{
    "model": "claude-fable-5.2",
    "messages": [{ "role": "user", "content": "Hello!" }]
  }'
```

---

## 🌍 Languages

The website speaks **12 languages**: English, Español, Deutsch, Français, Português, Italiano, Türkçe, 中文, 日本語, 한국어, हिन्दी, العربية — with a proper language picker, served over HTTPS.

---

## ❓ FAQ

<details>
<summary><b>Is it really free?</b></summary>

Yes — MIT provides this API at no charge. No subscription, no credit card, no token billing. Every model is free.

</details>

<details>
<summary><b>Do I have to accept the agreement every time?</b></summary>

No. Once per API key — the session lasts **24 hours**.

</details>

<details>
<summary><b>Which apps are supported?</b></summary>

Any OpenAI-compatible agent: **OpenCode** (recommended), Codex CLI, and more. You can also chat directly via PowerShell or connect your own app to the endpoints above.

</details>

<details>
<summary><b>Cannot connect?</b></summary>

1. Check the config file is in your project folder.
2. The base URL must end with `/v1`.
3. Restart the app and try again.

</details>

---

<div align="center">

**🎓 Free AI API — provided by Massachusetts Institute of Technology**

In partnership with **OpenCode**

[![MIT](https://img.shields.io/badge/MIT-Institute-red?style=flat-square)](https://aimitlab.tech)
[![OpenCode](https://img.shields.io/badge/OpenCode-Partner-750014?style=flat-square)](https://opencode.ai)

🌐 **https://aimitlab.tech**

</div>
