# ADR 0001 — Switch to Wolfram

Status: Accepted (historical, original date unspecified).

Idris 2 was used to verify category laws using dependent types. Type debugging and elementary proofs took up to 95% of development time, slowing experiments on Cayley and Yoneda. The research environment moved to Wolfram Language (Wolfram Engine and Jupyter Lab). Symbolic expressions make morphisms directly manipulable, and built-in graph and topology facilities reduce visualization boilerplate. Compile-time verification was replaced by symbolic algebraic checks to accelerate experiments.
