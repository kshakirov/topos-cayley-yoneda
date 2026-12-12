# Architecture

`Space` stores bytes in a Bigarray, allocates sequentially, and reads and writes little-endian u32 fields. `Product` stores the addresses of two projections. `Morphism` stores source, destination and a handler index into a Dynarray. `Cat_object` experiments with an eight-byte record for data and the next arrow.

The build currently fails because APPLY expects `int -> int` and ADD has type `Space.t -> int -> int -> unit`. The current code writes the arrow link at the destination. The sequential experiment calls for an outgoing link at the source. The shared object layout and representation of an absent link remain open.

## Next stage

`Automaton` holds the current address. `step` executes the outgoing morphism through APPLY and advances to its destination. `run` repeats steps until an object has no outgoing link. Implementation is pending. [ADR 0008](ADR-0008-Operating-Automaton)

[Русский](Architecture-RU)
