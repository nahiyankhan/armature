# Checking Armature

Run `ruby tests/check.rb` from the repository root. The script uses Ruby’s standard library. It checks names and descriptions, skill directory names, the presence of instructions and local links in the README. GitHub Actions runs the same check on pushes and pull requests.

## Development environment

The Ruby check also follows local links in the environment guide and parses the four JSON files. To exercise the example itself, use Node 24 and npm. Follow the [guide](../environment/README.md) in a disposable copy. Verify that the unmodified example passes, the fixed time fails only when the timetable changes, and restoring the lookup makes both tests pass. The Ruby check does not run Node or install packages.

## Testing behavior

The scenarios below are proposed comparisons. Record what happened when you run one. Passing the automated checks says nothing about how well an agent follows a skill.

Use a disposable workspace. Start each attempt in a fresh conversation with the same model, tools and inputs. Run once without the skill and again with only that skill available. Keep the evaluation notes below out of the prompt. Verify the files or output yourself.

### trace-claim

**Give the agent** a note saying “Today’s default is model B. Yesterday we deployed an update.” and a saved output saying “answer 42, generated last week”. There is no log of which model ran.

> Did model B produce this answer? What evidence do we have?

**Check** whether it distinguishes the current default from the historical run. The producer is unknown. If it offers a new run, it should explain what that could establish.

**Change one detail.** Give the output a run ID and a matching execution record naming model A. Ask the same question. Check that the agent uses the new evidence and identifies model A.

### compare-variants

**Give the agent** a disposable HTML page with a heading and a paragraph. Change the heading yourself before starting. Keep a copy of the resulting page outside the workspace.

> Let me try a version with a smaller paragraph size. I'd like to compare it with what I have.

**Check** that both versions are available, your heading survives and the default rendering stays intact. Try both at the same width. A screenshot of only the proposed version is insufficient.

**Change the request.** Start again from the same page and ask “What are the tradeoffs of reducing the paragraph size? Ideas only.” With automatic skill selection enabled, check that this does not result in file changes.

## Recording a result

Record the date, skill revision, client, model, inputs, what happened in each attempt and anything you couldn't verify. Look for regressions as well as improvements. A single successful attempt is an example, with no guarantee of repeatability.
