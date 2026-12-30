---
name: compare-variants
description: Build or inspect reversible side-by-side alternatives to a design, interaction or model output when the user wants to try a version before choosing. Skip requests for ideas only, direct fixes and already chosen changes.
---

Identify the choice the user is making. Locate the accepted version, including relevant uncommitted work. If the request is to inspect existing alternatives, compare those directly.

For a new exploration, use the project's lightest reversible option. Prefer an existing preview route, development flag, saved fixture or isolated experiment. Keep the default experience available. Protect unrelated local changes. Respect any read-only reference or branch restrictions.

- For a controlled comparison, match the content, starting state, dimensions, inputs and seed where possible. Vary the decision under test. Record differences that prevent a clean comparison.
- For open exploration, make each direction answer a different question. Say which convention each one deliberately breaks. Preserve first attempts if the question concerns first-pass quality.
- For interactive work, let the user perform the same action on each version. Inspect the result at its actual size and check the state most likely to expose a regression, such as a narrow viewport, a return from another view, or reduced motion.

Check that the baseline still behaves as expected. Offer a direct way to compare, one action to try and your recommendation with the tradeoff. Label simulations, recordings and live results accurately. Keep requested live previews available, list the actual URLs, and close test-only processes you started.

Stop before adopting an exploration unless the user has already chosen it. When they choose, carry over just the selected change, verify the default path and remove only temporary scaffolding that belongs to this task and is no longer needed.
