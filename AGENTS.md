# Resume Engine — Agent Instructions

Project-specific rules for `resume-engine`.

## 1. Application Emails
- Whenever drafting an application/cold email, do **not** paste the email body in the terminal.
- Write it to `email/<company-name>.txt` instead, in **plain text with zero formatting** (no Markdown bold/italics, no backticks, no blockquote `>`, no bullet styling beyond plain `- `).
- Include `To:` and `Subject:` headers at the top when known.
- Keep the terminal reply concise: point to the file path with a clickable link.

## 2. Tailoring & Honesty Rules
- **Source of truth:** `data/master.yaml`. Verify project claims against local repos (`../refind`, `../voice-query`, etc.) when unsure.
- **No overstated shipping claims:** Refind is not shipped on Play Store and Voice Query is in active development—avoid saying "shipped 4+ production-ready" or claiming Play Store / App Store Console publishing.
- **Project links:** Use `https://tanaygupte.dev/#refind` and `https://tanaygupte.dev/#voice-query`; for other projects use `https://tanaygupte.dev/<projectname>` (e.g., `https://tanaygupte.dev/care-pin`).
- **UI/design library naming:** Use `Uniwind`, not `HeroUI Native`.
- **Bullets:** Do not repeat the tech stack already listed beside the project name inside the project bullets.
- **Dates:** Use real en-dashes (`–`) in JSON date strings (e.g., `Aug 2022 – Apr 2025`), not `--`.

## 3. Build & Verification
- Route convention: `builds/<role>/<company>.json` (one-word role names: `product`, `frontend`, `mobile`, `fullstack`, `ai`).
- Always compile via `./resume compile <role>/<company>` and confirm `✓ 1 Page A4`.
- Visually inspect `builds/<role>/<company>.png` to ensure single-line Skills rows and balanced bottom margin.
- Never commit PDFs/PNGs; only commit JSON/template/config/email files when asked to push.
