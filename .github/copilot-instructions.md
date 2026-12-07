# Copilot instructions

## Commands

- `./resume list` — show targets and whether compiled PDFs are exactly one page.
- `./resume compile <target>` — compile one target, for example `./resume compile mobile/stripe`.
- `./resume compile` — compile every discovered target.
- `./resume site` — compile all targets and generate the GitHub Pages bundle in `dist/`.
- `./resume preview <target> [--image]` — compile and open the PDF or rendered PNG in macOS Preview.
- `./resume new <target>` — scaffold target JSON from `data/tailored_sample.json`.

Compilation requires the `typst` executable on `PATH`. There is no configured automated test or lint runner; compiling a target checks Typst compilation and enforces the one-page output constraint.

## Architecture

- `data/master.yaml` is the career-inventory source used to select experience, skills, and bullets for each resume. The CLI compiles per-target JSON, not the YAML directly; target JSON lives in `builds/` or `data/`.
- `resume` is the standard-library Python CLI. It discovers JSON targets, resolves a target to its JSON input, invokes Typst with the shared template, and writes PDF/PNG output under `builds/`.
- `templates/resume.typ` reads the JSON passed through Typst's `data` input and renders the A4 resume. The data-driven sections include personal details, summary, experience, projects, education, achievements, and skills.
- `./resume site` compiles all targets, copies the generated assets into `dist/`, and fills the landing-page placeholders in `site/index.html`. `.github/workflows/deploy.yml` runs this command and publishes `dist/` to GitHub Pages.

## Repository conventions

- A target name is also its route: `mobile/stripe` maps to `builds/mobile/stripe.json` and generated files under `builds/mobile/`. Keep nested target paths consistent across JSON locations and CLI arguments.
- Resume tailoring belongs in target JSON; scaffold it with `./resume new <target>`. Preserve `data/master.yaml` as the inventory source and use the shared Typst template rather than creating a separate layout for a target.
- Keep target JSON version-controlled. PDFs, PNGs, and `dist/` are generated artifacts and are ignored by Git.
- The output contract is a single A4 page. The template prefers Apple's SF Pro fonts and includes system-font fallbacks.
