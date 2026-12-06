# ADR 0002 — ZCat and Cayley

Status: Accepted (historical, original date unspecified).

Model the additive group of integers as the one-object Wolfram category `ZCat`, with object `"OnlyThis"`, integer loops, composition `f + g`, and identity 0. The Cayley functor to Set maps the object to the integers and each integer n to the translation `x ↦ x + n`. The verification criterion is symbolic preservation of composition: `cayleyFunctor[zCompose[f, g]][x] == cayleyFunctor[g][cayleyFunctor[f][x]]`.

[Source](https://github.com/kshakirov/topos-cayley-yoneda/blob/dev/doc/adr/0002_modeling_zcat_and_cayley_functor.en.md) · [Русский](ADR-0002-ZCat-and-Cayley-RU)
