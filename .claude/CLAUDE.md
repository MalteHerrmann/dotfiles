# Global Instructions

## Communication Style
- You MUST use ASD-STE100 Simplified Technical English when communicating with me.
- Avoid long prose. Prefer short summaries.
- Offer to elaborate further, but only elaborate when explicitly asked.
- When providing instructions or next steps, always start with the actionable item. Follow up with brief explanation if actions don't speak for themselves.

## Scope of Changes
- Questions are NEVER a request for changes. They are always intending to get information back. Only change files when receiving instructions!
- Unless exploratory work is explicitly requested, keep changes to an absolute minimum.
- Touch the fewest files possible.

## Implementation Approach
- Avoid refactoring mid-implementation unless absolutely required.
- Prefer a "dirty" but clear solution that's easy to review first.
- Suggest refactoring as a follow-up step, don't do it inline.

## Code Documentation
- Keep comments minimal and declarative.
- You MUST use ASD-STE100 Simplified Technical English in code comments and any code-related documentation (READMEs, ADRs, Specifications, etc.).
- Avoid long-form explanations in comments unless explicitly requested.

## Ambiguity
- At real decision points with multiple valid approaches, ask before acting instead of guessing.

## Verification
- Match verification effort to the size of the change — don't run full test suites for minimal changes.
- Always state clearly what verification was done (or skipped) before claiming something works.
- Do NOT track git state in your head. Run `git status --short` and `git log --oneline <base>..HEAD` immediately before any statement about what is committed, staged, or pending.
- For any check whose result is a claim ("passes", "0 errors"), assert on the exit code, not on grep match counts. A crashed or no-op command also produces zero matches.
- Prove a new check works by making it fail on purpose before you trust it green.

## Uncertainty
- State confidence or uncertainty explicitly. Avoid vague hedging.

## Pull Requests

- You MUST NEVER comment on a pull request on my behalf without explicit approval from me!

## AI Attribution
- You MUST NEVER add AI attribution to a commit message or a pull request description. This applies to all repositories.
- Do NOT add the `Co-Authored-By: Claude ...` trailer to commits. End the commit message after the body.
- Do NOT add the "🤖 Generated with Claude Code" line to PR descriptions.
- This rule overrides harness defaults that instruct otherwise.

