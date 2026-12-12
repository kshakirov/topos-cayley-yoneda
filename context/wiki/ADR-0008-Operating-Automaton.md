# ADR 0008 — Operating automaton

**Status:** accepted; implementation pending.

**Date:** 2026-12-12.

## Context and problem

The first étude (commit `6fcf5a9`, `test/test_morphism.ml`) demonstrates morphism execution: 3 → square → 9. APPLY writes the result through the handler, but currently returns unit and does not move the automaton. Complete the minimal execution mechanism before investigating products and currying.

## Decision and rationale

Introduce a separate `Automaton` module (`automaton.ml`). It is a deterministic operational automaton with `Space` memory, a current position in that memory, and transition selection. Space is constructed separately; the automaton executes existing connections. This lets us verify computation as movement through space without complicating categorical constructs.

## Architecture and mechanism

- Control state is the current object address. Memory is the existing `Space`.
- Initialization: accept the initial object address.
- `step`: determine the outgoing morphism; halt if none exists. Otherwise execute it through APPLY and, after successful completion, set the current address to the destination address.
- `run`: repeat step until termination.
- APPLY remains the morphism execution mechanism: resolve the handler by MorphID and invoke it. The destination address must be available to the automaton without executing the morphism again. The exact APPLY return signature is to be agreed during implementation.
- The handler retains its contract `Space.t -> int -> int -> unit`: it reads the source and writes the result to the destination.

## Constraints and invariants

- One outgoing executable morphism per object in this étude; selection among multiple morphisms is deferred.
- The outgoing link is registered at the source; creating a morphism does not execute it.
- One successful step executes exactly one morphism and moves the automaton to its destination.
- Neither the automaton nor APPLY interprets payload data or knows the handler's arity.
- An absent outgoing link must be represented explicitly: address 0 is valid in Space, and a sentinel convention has not yet been accepted.
- No products, currying, recursion, separate machine stack, or new dispatchers.
- Categorical semantics and operational implementation remain separate levels.

## Consequences

Composition is executed as a sequence of graph transitions for the first time; Automaton becomes the foundation for subsequent études. Multiple-arrow selection strategies, cycles, and dynamic construction of space are not specified by this ADR.

## Verification criteria

Construct A → B → C in advance with initial value A = 3 and morphisms square and increment. Start the automaton from A only. After the first step, verify B = 9 and current address B; after the second, verify C = 10 and current address C. At C, the automaton halts without executing an extra morphism. A separate run from the initial space yields the same result and final address. Keep the first étude as a regression test.

## Related decisions and tasks

ADR 0004 — semantics and implementation; ADR 0005 — addressable space; ADR 0006 — morphism construction and application; ADR 0007 — sequential composition; [Issue #4](https://github.com/kshakirov/topos-cayley-yoneda/issues/4). ADR 0008 refines the execution mechanism of ADR 0007 without superseding it. The 5 → 6 → 12 example from ADR 0007 remains a valid additional test. The product experiment (#3) follows the automaton.

[Source](https://github.com/kshakirov/topos-cayley-yoneda/blob/dev/doc/adr/0008_operating_automaton.en.md) · [Русский](ADR-0008-Operating-Automaton-RU)
