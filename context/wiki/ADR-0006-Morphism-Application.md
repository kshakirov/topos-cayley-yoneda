# ADR 0006 — Morphism construction and application

Status: Accepted convention, implementation incomplete. Date: 2026-12-06 (retrospective).

Creation records source, destination and handler ID and registers the outgoing link at the source, without executing the handler. APPLY invokes the handler using `Space.t -> int -> int -> unit`. The handler reads source and writes destination. The machine advances to the destination. Verify one arrow before composition. The current APPLY implementation fails to compile. Related: ADR 0005, ADR 0007, issue #3.

[Source](https://github.com/kshakirov/topos-cayley-yoneda/blob/dev/doc/adr/0006_morphism_construction_and_application.en.md) · [Русский](ADR-0006-Morphism-Application-RU)
