# armature

Personal utilities I use for coding work: agents and skills I reach for when I need them. Sharing them here in case they're useful to you too.

## What's here

| Item                                                       | Type  | What it does                                                                                                                                              |
| ---------------------------------------------------------- | ----- | --------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [slopaganda-panda](agents/slopaganda-panda.md)             | agent | Audits a codebase for maintainability risk and writes up what it finds, with file and line evidence. Read-only by design.                                 |
| [slopaganda-panda-tsx](agents/slopaganda-panda-tsx.md)     | agent | Audits TypeScript/TSX-focused code with panda-style maintainability review plus deterministic typecheck, lint, Biome, ast-grep, Knip, fallow, Deno tooling, and configured Stryker evidence. |
| [slop-slayer](agents/slop-slayer.md)                       | agent | Writes and rewrites prose so it sounds like a person talking. Bans em dashes, adverbs, passive voice, and the rule of three.                              |
| [vector-vandal](agents/vector-vandal.md)                   | agent | Builds and reviews interfaces starting from what renders on screen. Will pick a fight with your design system when the safe pattern looks generic.        |

## CLI helpers

`bin/slopaganda-panda lint` runs the read-only deterministic preflight for Slopaganda Panda TSX. Put `bin` on your `PATH` or call it directly from this repo:

```sh
bin/slopaganda-panda lint --scope changed
bin/slopaganda-panda lint --scope repo
bin/slopaganda-panda lint src/components/Checkout.tsx
```

It discovers repo-local typecheck, lint, Deno lint/check/fmt, Biome, ast-grep, Knip, fallow, and configured Stryker commands, runs only non-fixing checks, and prints agent-ready output. If TypeScript/TSX lint coverage or mutation-test setup is missing, it prints setup blockers so the agent can stop and ask what to configure instead of guessing.

## Using these

The agent files are [Agent Markdown](https://github.com/block/berd): YAML frontmatter, then instructions in the body. Copy one into your global agents directory and it shows up:

```sh
cp agents/vector-vandal.md ~/.agents/agents/
```

Use `<project>/.agents/agents/` instead if you want it scoped to one repo. [Berd](https://github.com/block/berd) and goose both read from those paths, and goose also picks up `.claude/agents/` and `.goose/agents/`.

I left `model` and `provider` out on purpose, so each file runs on whatever you've already got configured. The `avatar` refs point at Berd's bundled avatar catalog and other tools ignore them.

## License

[MIT](LICENSE)
