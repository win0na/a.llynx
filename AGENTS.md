# AGENTS.md

## purpose

this file defines the repo-wide defaults for human and ai contributors.

keep this file compact. put setup, install, rebuild, and workstation commands in `README.md`. put deeper llm-facing reference material in `llm/`.

## project overview

this repository contains **a.llynx** (`/æ lɪŋks/`), a local multi-provider cli/api proxy.

current implementation work is centered on the antigravity module. the broader target is support for the most common providers.

do not infer deep internals from this file alone. use:
- `README.md` for setup, build, and common commands
- `TEXT_STYLE.md` for repo-wide text and documentation style rules
- `llm/ARCHITECTURE.md` for the repo/module map
- the relevant source files for exact behavior

## working principles

- prefer small, focused changes over broad rewrites
- match existing module boundaries before introducing new ones
- keep current behavior honest in docs and code comments
- if instructions conflict, prefer:
  1. direct user instructions
  2. the nearest nested `AGENTS.md`
  3. this root file

## safety baseline

- never commit secrets, credentials, `.env` files, private keys, auth caches, or signing material
- never hand-edit generated artifacts if the project provides a generation path
- never use destructive git operations unless explicitly requested
- ask before changing deployment behavior or anything that could affect auth or state handling
- if a required check cannot be run, say so explicitly instead of claiming success

## verification

- run the smallest relevant verification available for the change
- if local verification cannot be run in the current environment, say so explicitly
