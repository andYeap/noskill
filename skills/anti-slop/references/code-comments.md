# Code Comment Hygiene Reference

Read together with `SKILL.md` whenever writing, reviewing, or cleaning code comments.

> **Strict Scope Guardrail:** modify **comments only**. Never alter executable code, identifiers, imports, formatting, indentation, whitespace, control flow, or logic. When in doubt, leave the code untouched.

---

## 1. Comments to Remove or Simplify

Each entry cites the tell, why it reads as AI slop, and the fix:

- **Decorative separators:** banners built from repeated characters, box drawing, or ALL-CAPS headers (`// ====== AUTH ======`, `/* ---- ROUTES ---- */`). Replace with one plain line, or delete if it adds nothing.
- **Restating the obvious:** repeating the next line or declaration (`// Initialize count` above `let count = 0`, `// User class` above `class User {}`, `const age = 25; // Age is 25`). Delete.
- **Workflow narration:** `// Step 1: Validate input`, `// Step 2: Process`, `// First... Next... Finally...`. Delete (if control flow is genuinely confusing, that is a code-structure issue, not a missing comment).
- **Empty labels:** `// Main logic`, `// Helper function`, `// Error handling`, `// Note: This is important.` Delete unless carrying a concrete fact (`// Retries happen only on 5xx` stays).
- **Vague placeholders:** `// TODO: Improve this`, `// Future improvements`, `// Add more validation`. Delete; keep a TODO only when it names a specific actionable task with context.
- **Signature echoes:** JSDoc/docstring repeating `@param price The price.` and `@returns Total price.` Strip echoes; keep docs explaining business rules, edge cases, assumptions, algorithms, side effects, API behavior, or security.
- **Decorative emoji:** `// ✅ Validation`, `// 🚀 Performance`. Replace with plain text or delete.
- **End markers:** `} // end if`, `# End of function`. Delete unless preventing genuine confusion in an unusually long block.
- **Over-explained comments:** multi-line paragraphs stacking history, issue numbers, and `"because X, so Y, therefore Z"` chains around a one-line fact. Cut to the constraint alone: **one line, two at most, never three**.
- **Line-by-line narration:** commenting every trivial statement in a block. Replace with one concise comment per logical block (or none).
- **Stiff or loud wording:** `"This function is responsible for validating whether..."` or `// MAIN LOGIC`. Rewrite short, natural, sentence-case developer notes (`// Validate credentials before issuing a token.`).

---

## 2. Preserve Valuable Comments (Not a Ban)

Never remove comments that explain:
- business logic and intent
- architectural decisions
- security considerations
- performance trade-offs
- concurrency behavior
- protocol details & API contracts
- workarounds and platform traps
- edge cases and assumptions
- licensing and legal notices

Example that earns two lines (two distinct facts):
```js
// Stripe may retry webhook deliveries for up to three days.
// Ignore duplicate events using the event ID.
```

*Value is not length:* even valuable comments stay concise (1 line, or 2 only when the second carries a new fact).

---

## 3. Code Comment Checklist

- [ ] Every remaining comment adds information the code itself does not show.
- [ ] No decorative separators, ALL-CAPS banners, or box-drawn headers.
- [ ] No obvious restatements, signature echoes, or step-by-step workflow narration.
- [ ] No empty labels, vague TODOs, decorative emoji, or habitual end markers.
- [ ] Density is at most one comment per logical block, not one per line.
- [ ] Every comment is 1 line (or 2 only when the second carries a distinct fact).
- [ ] Tone is short, natural, and sentence case.
- [ ] **Scope guardrail held:** only comments changed; code untouched.
