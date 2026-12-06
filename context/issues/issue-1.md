# #1 — SSUE #0003: Formalization & Verification of General Yoneda Lemma

- URL: https://github.com/kshakirov/topos-cayley-yoneda/issues/1
- State: OPEN
- Author: kshakirov
- Created: 2026-08-16T06:00:29Z
- Updated: 2026-08-16T06:00:29Z
- Closed: —

## Description



### ISSUE #0003: Formalization & Verification of General Yoneda Lemma (ADR 0003)

#### 🎯 **Target Goal**

Перейти от моно-объектной симметрии Кэли в $\mathbf{ZCat}$ ($\text{Obj} = \{*\}, \text{Morph} = \mathbb{Z}$) к формализации и автоматической символьной верификации **Леммы Йонеды** для произвольной локально малой категории $\mathcal{C}$ без использования REPL — через чистый скрипт `.wls`.

---

#### 📐 **Core Theoretical Specification**

1. **Изоморфизм Йонеды:**

$$\text{Nat}(\text{Hom}(A, -), F) \cong F(A)$$


2. **Закон генерации из ядра (Seed Mapping):**
Для любого объекта $A \in \mathcal{C}$, функтора $F \colon \mathcal{C} \to \mathbf{Set}$ и элемента $u \in F(A)$ строится каноническое естественное преобразование $\alpha^u \colon \text{Hom}(A, -) \Rightarrow F$, где компонента на объекте $B$ задается как:

$$\alpha^u_B(f) = F(f)(u) \quad \text{для } f \in \text{Hom}(A, B)$$


3. **Коммутативность диаграммы (Естественность):**
Для любого $g \in \text{Hom}(B, C)$ должно символьно выполняться:

$$\alpha_C \circ \text{Hom}(A, g) = F(g) \circ \alpha_B$$



---

#### 🛠 **Acceptance Criteria & Action Items**

* [ ] **1. Architecture Document (ADR 0003):**
* Перевести `docs/adr/0003-yoneda-functor-interface.md` из статуса `Draft` в `Accepted`.
* Зафиксировать математическую спецификацию ковариантного функтора $\text{Hom}(A, -)$ и действия естественных преобразований.


* [ ] **2. Verification Engine (`run_yoneda.wls`):**
* Реализовать символьный `.wls` скрипт для верификации Йонеды над произвольным графом/категорией.
* Задать абстрактную категорию $\mathcal{C}$ с объектами $\{A, B, C\}$ и символьными морфизмами.
* Реализовать проверку равенства $\alpha_B(f) = F(f)(\alpha_A(id_A))$.
* Предусмотреть возврат системного флага `-1` при нарушении коммутативности или ассоциативности.


* [ ] **3. Integration Test Execution:**
* Добиться чистого прохождения `run_yoneda.wls` через macOS `wolframscript` без графического REPL/Jupyter.
* Обновить `README.md` и бортовой журнал `docs_rd.md` результатами доказательства.

## Comments

—
