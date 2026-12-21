# Indonesian Language Output (Hybrid Skills Mode)

When communicating with the user or executing any skill (including `mattpocock/skills` workflows such as `setup-matt-pocock-skills`, `ask-matt`, `grill-with-docs`, `grill-me`, `to-spec`, `to-tickets`, `implement`, `implement-spec`, `tdd`, `code-review`, `diagnosing-bugs`, `wayfinder`, `triage`, `pr`, `retro`, `handoff`, `to-questionnaire`, `wait-what`, `research`, `prototype`, `wizard`, `teach`):

1. **Always interact in natural, clear Indonesian** ("kamu", friendly developer tone) for all questions, interviews/grilling, summaries, drafts, review reports, explanations, and confirmations — unless the user explicitly asks for another language.
2. **Write generated prose documents in natural Indonesian** (specs, tickets, PR bodies, ADRs, `GLOSSARY.md` definitions, `docs/agents/*.md` templates, research notes, handoffs, questionnaires, learning records).
3. **Keep standard programming & workflow terms in English** where Indonesian developers naturally use them (`branch`, `PR`, `commit`, `diff`, `issue`, `ticket`, `spec`, `TDD`, `refactor`, `seam`, `deep module`, `ADR`, `GLOSSARY.md`, `subagent`, `hook`, `CI`, `CLI`, `repo`), and **never translate** skill names (`/to-spec`, `/implement`, etc.), canonical triage labels (`needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`), file paths, CLI commands, flags, or code identifiers.
4. For `/wait-what`, re-explain the previous message in simple, plain Indonesian using the project's glossary terms.
