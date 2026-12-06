# #3 — Categorical Automaton: MORPHISM и APPLY для ADD

- URL: https://github.com/kshakirov/topos-cayley-yoneda/issues/3
- State: OPEN
- Author: kshakirov
- Created: 2026-11-08T21:54:13Z
- Updated: 2026-11-21T22:00:35Z
- Closed: —

## Description

**Задача:** Реализовать первый эксперимент: `((5,3) \xrightarrow{ADD} 8)`.

- `PAIR` — адресуемый объект с проекциями.
- `MORPHISM` — адресуемая связь входа и результата, `MorphID` указывает на исполняемый код.
- `CREATE_MORPHISM` создаёт связь без вычисления.
- `APPLY` исполняет морфизм и переводит курсор к результату.

Сохранить разделение категориальной семантики и физического представления.

## Comments

### kshakirov — 2026-11-08T21:54:21Z

https://github.com/kshakirov/topos-cayley-yoneda/issues/3#issuecomment-6727645190

Начальный прототип `Space/Product` уже строит пару. Следующий шаг — связать её с морфизмом и получить результат в отдельной области памяти.

Разделение `CREATE` и `APPLY` открывает возможность отложенного исполнения. Пока реализуем минимальный эксперимент, не проектируя весь автомат заранее.

### kshakirov — 2026-11-21T22:00:34Z

https://github.com/kshakirov/topos-cayley-yoneda/issues/3#issuecomment-7069874104

Tenemos algo material: `MORPHISM` теперь занимает 12 байт, хранит `source`, `target` и `MorphID`, а `CREATE_MORPHISM` создаёт узел без вычисления. Первый ADD-морфизм материализован по адресу `44`. Следующий момент истины — `APPLY`.
