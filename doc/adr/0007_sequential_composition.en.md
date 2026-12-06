# ADR 0007 — Sequential composition

Status: Accepted scope for the first experiment. Date: 2026-12-06 (retrospective).

Use one outgoing arrow per object in this experiment. Follow it, call its handler and move to the destination. Stop when no link remains. Agree on the object layout and absence representation before implementation because offset zero can be valid. Verify 5 → 6 → 12 and termination at the final object. Related: ADR 0005, ADR 0006, issue #3.
