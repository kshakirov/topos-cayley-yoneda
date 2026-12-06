# ADR 0005 — Addressable space

Status: Accepted for the OCaml prototype, recorded retrospectively. Date: 2026-12-06.

Use a Bigarray byte arena, sequential allocation and u32 little-endian offsets. An arrow stores source, destination and handler index in 12 bytes. The handler index addresses a Dynarray entry. Verify byte access and address links. Reclamation, tags and a shared composite-object layout remain open.

[Source](https://github.com/kshakirov/topos-cayley-yoneda/blob/dev/doc/adr/0005_addressable_space.en.md) · [Русский](ADR-0005-Addressable-Space-RU)
