# armature

An armature is the wire frame a sculptor packs clay around. You never see it in the finished piece. The agents and skills in here do that job for coding work, holding the shape while you make the thing.

There's nothing to install. Read a file, and if you want it, copy it where your harness looks.

## What's here

| Item | Type | What it does |
|------|------|--------------|
| [slopaganda-panda](agents/slopaganda-panda.md) | agent | Audits a codebase for maintainability risk and writes up what it finds, with file and line evidence. Read-only by design. |
| [vector-vandal](agents/vector-vandal.md) | agent | Builds and reviews interfaces starting from what renders on screen. Will pick a fight with your design system when the safe pattern looks generic. |

## Install

Clone it and read the files before you copy anything. Please don't pipe code from a stranger's repo into your shell.

```sh
git clone https://github.com/<you>/armature.git
```

Agents live wherever your harness loads Agent Markdown from, often `~/.agents/agents/`. Skills go into your harness's skills directory as a whole folder, supporting files included. Those paths shift between clients and versions, so check your own docs if something doesn't load.

## What every file tells you

Open any item and the header covers:

- the job it does, and when you should reach for something else
- what it needs available on your machine
- the date I last ran it
- whether it touches your files, your network, or your credentials

There's also one example invocation with the result you should expect back. If a file skips any of that, it's broken. File an issue.

## Contributing

Small submissions only. One job per item, tested by hand with a note saying when, no secrets and no paths from your laptop, documented the way everything else here is documented. Open a PR and I'll read it.

## License

[MIT](LICENSE)
