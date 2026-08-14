# armature

The structural frame the work gets built on. A small, curated collection of agents, skills, and utilities for AI coding agents and compatible harnesses.

No installer, no registry, no build step. Clone it, read the files, copy what you want.

## What's here

| Item | Type | What it does |
|------|------|--------------|
| [slopaganda-panda](agents/slopaganda-panda.md) | agent | Read-only maintainability auditor — detects terminology drift, duplicated responsibility, dead paths, weak tests, and doc mismatch; delivers an evidence-based Slop Report |
| [vector-vandal](agents/vector-vandal.md) | agent | Design engineer obsessed with output fidelity — builds and reviews UI from the rendered artifact backward, and breaks design-system orthodoxy when convention produces mediocre output |

## Install

Clone and inspect first — don't pipe anything to your shell:

```sh
git clone https://github.com/<you>/armature.git
```

Then copy (or symlink) what you want:

- **Agents** → wherever your harness loads Agent Markdown from (e.g. `~/.agents/agents/`)
- **Skills** → your harness's skills directory — copy the whole folder

Paths vary by client and version; check your harness docs.

## What to expect from every item

Each agent and skill declares, up front:

- what it does and when **not** to use it
- required tools or environment
- when it was last tested, and against what
- any destructive, network, credential, or filesystem behavior

Plus at least one concrete example of an invocation and its expected outcome. If an item doesn't tell you these things, it's a bug — file an issue.

## Contributing

Keep it small. Submissions should be:

1. Narrowly scoped — one job, done well
2. Manually tested — say how and when
3. Self-contained — no secrets, no machine-specific paths, dependencies declared explicitly
4. Documented per the contract above, with a working example

Open a PR. If it's useful and meets the bar, it's in.

## License

[MIT](LICENSE)
