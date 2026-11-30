# simplugload

Plugin loader by capability fixpoint

Loads every plugin `p(Name, Requires, Provides)` whose required capabilities are available. Loaded plugins add the capabilities they provide, and loading repeats until nothing more can load (the least fixpoint).

Based on: simplug (LucianOS suite)

## Usage

```prolog
?- consult('simplugload.pl').

?- run(host([],[]), Out).
Out = [].

?- run(host([fs],[p(a,[net],[]),p(b,[fs],[net])]), Out).
Out = [a,b].

?- run(host([fs],[p(player,[],[]),p(chat,[],[fs,net]),p(sync,[],[gui])]), Out).
Out = [chat,player,sync].

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `simplugload.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
