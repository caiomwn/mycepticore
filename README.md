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

## Evolve a method across two passes

- Use [Mycepticore Learning Cycle](skills/mycepticore-learning/SKILL.md) to test a recurring workflow, retain only supported learning, then look for a counterexample in the next task. Separate observations from hypotheses, test a plausible alternative, and use the result to keep, revise, or retire a rule. If the test missed a class of failure, revise the test method too.
- Replay the [synthetic two-pass example](skills/mycepticore-learning/references/two-pass-example.md) offline: run python3 examples/verify-learning-cycle.py with Python 3.10 or newer. It demonstrates a rule and its acceptance check changing under new evidence, not autonomous learning or agent effectiveness.
- For Claude, zip the mycepticore-learning folder itself (including its resources) and upload it as a skill if your workspace permits. If upload is disabled, attach SKILL.md as ordinary task context. The [Artifact starter prompt](examples/claude-artifact-prompt.md) is optional; the skill does not need an Artifact or a connection to the internet.

Licensed under the [Apache License, Version 2.0](LICENSE).
