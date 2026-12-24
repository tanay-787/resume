# Resume Engine

A minimal, zero-bloat, ATS-compliant, single-page A4 resume generator powered by [Typst](https://typst.app) and Apple's genuine San Francisco Pro typography.

## Architecture

- **`resume`**: Shared management CLI (pure Python 3, zero third-party dependencies).
- **`templates/resume.typ`**: Production-calibrated single-page A4 Typst template with dynamic JSON injection.
- **`data/master.yaml`**: The single source of truth containing 100% of your career inventory, metrics, and tagged bullets.
- **`data/tailored_sample.json`**: Baseline profile data.
- **`builds/`**: Houses company-specific JSON data (version-controlled) and generated PDFs/PNGs (git-ignored, compiled on demand).
- **`jds/`**: Directory to store target job descriptions.
- **`email/`**: Plain-text, unformatted application email drafts (`<company-name>.txt`).

## Quick Reference

```bash
# List all resumes and page health
./resume list

# Compile a specific resume (asserts strictly 1 page A4)
./resume compile stripe

# Compile all resumes
./resume compile

# Preview in macOS Preview
./resume preview stripe
./resume preview stripe --image

# Scaffold a new target JSON
./resume new uber
```

## Workflow with Infy in `agy`

1. Paste a Job Description or link into `agy`.
2. Infy selects matching bullets & skills from `data/master.yaml` and writes `builds/<company>.json`.
3. Compile and verify via `./resume compile <company>`.
4. Inspect output via `./resume preview <company>`.
5. Write plain-text application emails (if needed) to `email/<company-name>.txt`.
