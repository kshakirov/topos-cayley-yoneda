# Категориальная машина

Исследуем, как исполнять категориальную композицию переходами между адресуемыми объектами. Основной прототип — [пространственный автомат на OCaml](experiments/categorical-automaton/).

## Computer Science Passport

Композиция морфизмов, универсальные свойства, символьные преобразования, операционная семантика и пространственные вычислительные автоматы.

## Текущий эксперимент

Ближайшая цель — пройти цепочку **5 → (+1) → 6 → (×2) → 12** и остановиться на конечном объекте. Эксперимент с произведением и ADD остаётся в [тикете №3](https://github.com/kshakirov/topos-cayley-yoneda/issues/3).

Из корня репозитория:

```sh
cd experiments/categorical-automaton
dune build
dune exec ./main.exe
```

Текущая сборка останавливается в `main.ml` из-за несовместимых сигнатур APPLY и обработчика ADD. Запуск потребует устранить эту ошибку.

## История

- [Wolfram](src/) — морфизмы как выражения, композиция, Кэли и Йонеда. Ранее проверенный способ запуска — `wolframengine -script src/0002-minimal-morphism/experiment.wls` из корня.
- [Ассемблер](category-graph-machine/) — прямые переходы и ячейки A/B/C. Инструкция сборки находится в [Makefile](category-graph-machine/experiments/0001-one-arrow/Makefile). Ожидаемое значение по коду — 110. Запуск в этой проверке не подтверждён.

[Wiki RU](https://github.com/kshakirov/topos-cayley-yoneda/wiki/Home-RU) · [Wiki EN](https://github.com/kshakirov/topos-cayley-yoneda/wiki/Home-EN) · [Решения](https://github.com/kshakirov/topos-cayley-yoneda/wiki/Engineering-Decisions-RU) · [Тикеты](https://github.com/kshakirov/topos-cayley-yoneda/issues)

