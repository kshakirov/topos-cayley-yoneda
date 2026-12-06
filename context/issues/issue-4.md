# #4 — OCaml — first sequential composition / Первая последовательная композиция

- URL: https://github.com/kshakirov/topos-cayley-yoneda/issues/4
- State: OPEN
- Author: kshakirov
- Created: 2026-12-06T19:22:28Z
- Updated: 2026-12-06T19:22:28Z
- Closed: —

## Description

### RU — Первая последовательная композиция

Исполнить 5 → (+1) → 6 → (×2) → 12 движением по адресуемым объектам.

- [ ] Согласовать формат объекта и обозначение отсутствующей связи.
- [ ] Связать три объекта двумя морфизмами и зарегистрировать исходящие связи в источниках.
- [ ] Вызвать обработчики по сигнатуре `Space.t -> int -> int -> unit`.
- [ ] Проверить 6 и 12, адрес конечного объекта и остановку.
- [ ] Зафиксировать результат проверки и коммит.

Без пары, рекурсии и новых диспетчеров. Предварительный эксперимент для #3.

### EN — First sequential composition

Execute 5 → (+1) → 6 → (×2) → 12 by traversing addressable objects.

- [ ] Agree on the object layout and representation of an absent link.
- [ ] Connect three objects with two morphisms and register outgoing links at their sources.
- [ ] Call handlers using `Space.t -> int -> int -> unit`.
- [ ] Verify 6 and 12, the final object address and termination.
- [ ] Record the verification result and commit.

Scope excludes products, recursion and new dispatchers. Prerequisite for #3.

[ADR 0006 EN](https://github.com/kshakirov/topos-cayley-yoneda/blob/dev/doc/adr/0006_morphism_construction_and_application.en.md) · [RU](https://github.com/kshakirov/topos-cayley-yoneda/blob/dev/doc/adr/0006_morphism_construction_and_application.md)

[ADR 0007 EN](https://github.com/kshakirov/topos-cayley-yoneda/blob/dev/doc/adr/0007_sequential_composition.en.md) · [RU](https://github.com/kshakirov/topos-cayley-yoneda/blob/dev/doc/adr/0007_sequential_composition.md)

## Comments

—
