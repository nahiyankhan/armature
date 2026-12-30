# How I set up a project for an agent

I like being able to leave an agent alone long enough to get something working. When I come back, I want to spend my time using it. If I find myself pointing out the same problem in the code a third time, I try to turn it into a check the agent can run without me.

I keep the instructions short. The project knows how to run its own checks. I still have to decide whether I like what we made.

## Try it in five minutes

The [TypeScript example](typescript/) has a timetable, two tests and the checks I use to keep small modules manageable. It runs in its own folder with Node 24 and npm. From the root of an Armature checkout, run

```sh
cd environment/typescript
npm ci --ignore-scripts
npm run check
```

Both tests should pass. In [departure.ts](typescript/src/departure.ts), replace the return line with

```ts
  return trips.some((trip) => trip.route === route) ? '09:10' : undefined;
```

Run `npm run check` again. The formatting and type checks pass. The answer for the original trip is still correct. Move the trip to 09:25 and the [test](typescript/src/departure.test.mjs) fails. Put the original line back and run the checks once more.

That second timetable is the part I’d spend time on. Which input could you change in your project to make a convincing but wrong implementation give itself away?

## What I put where

| Where | What I put there |
| --- | --- |
| Personal agent instructions | How much the agent can decide, when I want a comparison and how to report a result. Borrow a paragraph from [working together](../templates/AGENTS.fragment.md). |
| Project instructions | The runtime, commands, design conventions, limits on live calls and the parts I need to inspect myself. Adapt the [project template](project.md). |
| Project scripts and CI | The checks that can give the agent a definite answer. Keep a single command for the common case. |
| One short note | The [question I want to come back to](../templates/current.md), the comparison and where to stop. Replace the question when it changes. Keep old findings elsewhere. |
| Skills | Repeated work that needs judgment. I use [compare-variants](../skills/compare-variants/SKILL.md) to keep two versions available and [trace-claim](../skills/trace-claim/SKILL.md) to follow a result back to a run. [How to try the skills](../README.md#using-a-skill). |

Start with one change. If the agent already knows how to do something from the repository, leave it there.

## The TypeScript settings

The example pins Biome 2.6.11 and TypeScript 5.9.3. The [scripts](typescript/package.json) are small enough to inspect.

| Command | What it covers |
| --- | --- |
| `npm run lint` | Biome checks formatting, imports and lint rules in the configured files. Warnings fail the check. |
| `npm run typecheck` | Strict TypeScript for the source, including potentially missing entries in indexed lookups. |
| `npm test` | Node runs the JavaScript tests against the TypeScript source. |
| `npm run check` | All three in order. It leaves the source as it found it. |
| `npm run format` | Rewrites formatting. Review the diff before keeping it. |

In [biome.json](typescript/biome.json) I use 300 nonblank lines per file, 100 per function and a cognitive complexity limit of 20. I also reject explicit `any` and non-null assertions. When a function gets that involved, I want the agent to look for a responsibility it can name and test separately. Compressing the code to fit defeats the point.

The [TypeScript config](typescript/tsconfig.json) assumes Node can run the code by stripping types. A browser app, bundler or framework will have its own compiler settings. Keep those. The example’s Biome scope covers `src` and three config files. Adjust that list for your own folders.

## Fitting this to an existing project

Read its instructions, lockfile, package scripts and CI first. Keep the existing package manager. Run the current checks before changing rules so you know which failures you inherited. If you adopt a rule, test it with a small violation and then remove the violation. Keep broad formatting changes separate from feature work.

For an interactive web app I often reach for TypeScript, React and Vite. For a writing site I like Astro. Where a project uses Tailwind, start with its existing utilities and tokens. I reach for custom CSS when an effect or interaction needs it. Keep the local formatter and Tailwind version in mind before copying class names or syntax.

For interface changes, give the agent a way to run the actual interaction. Playwright is useful for repeatable steps. Ask for a preview at a narrow and a wide width, with the same content in each version. Check keyboard use and reduced motion where relevant. Try it yourself before choosing.

For AI features, keep a small offline case with its inputs, output and any interventions. Save a second case for later. If the question calls for a live model, agree on the data and budget first. A replay can check what your interface does with a response. It cannot tell you what the model will say next time.
