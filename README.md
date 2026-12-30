# armature

Personal tools and notes for building software with AI agents. Take the ones you find useful and adapt them to the way you work.

## Where I'd start

If an agent has just told you something works, [write down what you think you can claim](checks/check-my-work.md). Then ask it to show you how it got one particular result.

> Pick one answer from the last run. Show me the input, the output and the record that connects them. What did we have to tell it ahead of time? What can’t we tell from the files we kept?

That's the short version of [trace-claim](skills/trace-claim/SKILL.md). You can try it in your current conversation.

## What do you want to do?

| I want to… | Take this | How to use it |
| --- | --- | --- |
| Give an agent a way to check its own changes | [development environment](environment/README.md) | Try the runnable TypeScript example or borrow the checks |
| Tell an agent how to run this particular project | [project instructions](environment/project.md) | Adapt the template to your repo |
| See another version without losing the one I like | [compare-variants](skills/compare-variants/SKILL.md) | Skill |
| Find out what a result actually demonstrates | [trace-claim](skills/trace-claim/SKILL.md) | Skill |
| Review the work without giving away my own opinion | [second opinion](prompts/second-opinion.md) | Prompt for a fresh conversation |
| Find the corrections I keep making | [find your own habits](prompts/find-your-own.md) | Prompt for material you choose |
| Leave one question for the next session | [current question](templates/current.md) | Fill in a project note |
| Set expectations about what an agent can decide | [working together](templates/AGENTS.fragment.md) | Borrow a line for your instructions |
| Check whether I can stand behind a claim | [check my work](checks/check-my-work.md) | Work through it yourself |

The skills, prompts, templates and checklist are early drafts. The [test cases](tests/README.md) describe the behavior I want to check.

## Setting up a project

I try to put recurring corrections somewhere the agent can catch them while it works. The [environment guide](environment/README.md) shows what goes in personal instructions, what belongs in a project and what I can check with code.

The [small TypeScript project](environment/typescript/) comes with Biome, strict types and two tests. Try giving it an answer that happens to be right for the first example. See which check catches it when the input changes. You can use the rest of Armature without installing Node.

## Using a skill

Open the file and read it first. Paste the body into a conversation to try it once. To reuse it, copy the whole folder into a skills directory your agent reads. Each uses the [Agent Skills format](https://agentskills.io/specification).

With the [skills CLI](https://github.com/vercel-labs/skills), list the available skills or copy one into a Codex project. Run these commands from the project you want to use it in.

```sh
npx skills add nahiyankhan/armature --list
npx skills add nahiyankhan/armature --skill trace-claim -a codex --copy
```

If you have a local checkout, substitute its absolute path for `nahiyankhan/armature`. To try the other skill, replace `trace-claim` with `compare-variants`.

The two skills contain text only. They give instructions to an agent that may have access to files and tools. Check those permissions before trying them on private work.

## Agents

These are standalone [Agent Markdown](https://github.com/block/berd) profiles. Choose one when you want a particular reviewer or working style.

| Agent | What it does |
| --- | --- |
| [slopaganda-panda](agents/slopaganda-panda.md) | Audits maintainability and cites files and lines. Its instructions call for a read-only review. |
| [slop-slayer](agents/slop-slayer.md) | Rewrites prose using an opinionated set of style rules. |
| [vector-vandal](agents/vector-vandal.md) | Builds and reviews interfaces starting from what renders on screen. |

For Berd or goose, copy a profile into your agents directory. From this checkout, for example, run the following. The `-i` flag asks before replacing a file.

```sh
mkdir -p ~/.agents/agents
cp -i agents/vector-vandal.md ~/.agents/agents/
```

Use `<project>/.agents/agents/` to scope the profile to one repo. The profiles leave the model and provider up to you. The avatars come from Berd.

## Contributing

If something goes wrong, include the file, agent and version you used, a small sanitized example, what you expected and what actually happened. Please leave out private conversations, source code you can't share and credentials.

For a change to a skill, include a case where the existing guidance falls short and how to check the fix. Run `ruby tests/check.rb` from the repository root to check the catalog and metadata. See [testing](tests/README.md) for how to compare behavior.

## License

[MIT](LICENSE)
