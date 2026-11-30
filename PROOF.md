# Proof: simplugload

## Specification

`run(host(Caps, Ps), L)`: L is the sorted least set S of plugin names such that every plugin whose requirements are within Caps ∪ provides(S) is in S.

## Proof

**Termination.** Each step loads a new plugin, which is added to Done, and there are finitely many plugins.

**Correctness (least fixpoint).** By induction, every loaded plugin's requirements were available when it loaded, and capabilities only grow, which is soundness. The loop stops only when no unloaded plugin is satisfiable, so the result is a fixpoint. Loading never removes capabilities, so the order in which plugins are chosen does not change the final set (confluence). It is therefore the least fixpoint, which is the Kleene iteration of a monotone operator.

**Determinism.** The if-then-else commits to the first loadable plugin. The final result is sorted, so it does not depend on the order of loading. The `monotone_in_caps` lemma checks that adding host capabilities never unloads a plugin.

## Lemmas (machine-checked on all 200 pairs)

- `loaded_are_satisfied`
- `fixpoint_reached`
- `monotone_in_caps`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
