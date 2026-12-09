# Mycepticore

**Open infrastructure for evolving intelligence.**

Mycepticore is a small working contract for people and AI agents. It puts initiative and human authority together: explore alternatives, act within agreed boundaries, and let verified results change the next step.

## Start here

Give one agent [AGENTS.md](AGENTS.md), a reversible goal, and the smallest relevant evidence. Use the tools and files you already have. No model provider, service, or orchestrator is required.

## Try it: the green test from the wrong revision

Requires Git 2.28+ and Bash. From this directory, run:

```sh
bash examples/verify-handoff.sh
```

The script creates and cleans up a temporary, offline Git repository. A fictional handoff cites a genuinely passing check, but a later revision fails that same check. The script executes both and reports which revision each result supports. A successful demo ends with **HOLD**: the example worked; the current revision did not pass.

To try it with an agent, ask it to resume this fictional task. Have it state which evidence applies, what it actually ran, why it would hold or proceed, and what would change the decision. Do not treat the demo as proof that the contract improves agents or saves tokens. Compare the same task with and without the contract before making that claim.

Licensed under the [Apache License, Version 2.0](LICENSE).
