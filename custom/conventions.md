# Project conventions

Rules of this wiki that a method sync never overwrites. They add to `AGENTS.md`.

## The robotelos repository is the authority

During the Systems42 trial, the documents in the robotelos repository
(`docs/PRD.md`, `docs/adr/`, `docs/architecture/`) are the authority. This wiki
is a derived view of them.

- When a wiki page and a robotelos document disagree, the robotelos document
  wins. Raise an Issue on the wiki page, not a decision record.
- When two robotelos documents disagree with each other, ask the human, and
  propose a docs fix in robotelos. Accepted ADRs outrank the PRD where the PRD
  carries an older wording.
- A decision record here mirrors a robotelos ADR and names it; this wiki does
  not take architecture decisions of its own.

Origin: closing round of [[raw/sources/SRC-001-robotelos-prd-2026-12-02]], Q4 (2026-12-08).
