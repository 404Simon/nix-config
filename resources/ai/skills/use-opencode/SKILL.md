---
name: use-opencode
description: Delegate work to OpenCode subagents running DeepSeek V4.1 Flash (OpenCode Go). Use when the user says "use opencode", asks for opencode subagents, or invokes /use-opencode.
---

Delegate with `delegate_task`, target `{providerInstanceId: "opencode", model: "opencode-go/deepseek-v4.1-flash"}`. Never substitute another model; if it's unavailable, say so.

If the user named the work, delegate that. If not, split the current task yourself and hand the weaker model the parts that are:
- **Research**: reading repos, docs, or the web and reporting facts with sources.
- **Aggregation**: gathering, comparing, or tabulating data across many files or sources.
- **Implementation**: executing a concrete plan you wrote (exact files, steps, acceptance checks).

Keep planning, judgment calls, and final synthesis/review for yourself. Run independent pieces in parallel, give each a self-contained brief (it gets no chat history), then check and combine the results.
