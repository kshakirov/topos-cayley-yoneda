# #4 — OCaml — first sequential composition / Первая последовательная композиция

- URL: https://github.com/kshakirov/topos-cayley-yoneda/issues/4
- State: OPEN
- Author: kshakirov
- Created: 2026-12-06T19:22:28Z
- Updated: 2026-12-12T21:08:26Z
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

### ADR 0008 — Операционный автомат / Operating automaton

**RU.** Основная проверка: `3 → square → 9 → increment → 10`. Проверить значение и адрес после каждого `step`, остановку на конечном объекте и тот же результат отдельного `run`. Представление отсутствующей связи и сигнатура возврата APPLY открыты. Цепочка `5 → 6 → 12` остаётся дополнительной проверкой.

**EN.** Primary check: `3 → square → 9 → increment → 10`. Verify the value and current address after each `step`, termination at the final object, and the same outcome in a separate `run`. The absent-link representation and APPLY return signature remain open. The `5 → 6 → 12` chain remains an additional check.

[ADR 0008 RU](https://github.com/kshakirov/topos-cayley-yoneda/blob/dev/doc/adr/0008_operating_automaton.md) · [EN](https://github.com/kshakirov/topos-cayley-yoneda/blob/dev/doc/adr/0008_operating_automaton.en.md)

## Comments

—
