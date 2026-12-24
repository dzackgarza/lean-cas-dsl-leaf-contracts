# Plan: the interface of sets with injective maps

| Task | Role | Result | Budget |
| --- | --- | --- | --- |
| T002 | integration | `docs/roles/contract.md`, checked against the finished tools | 1h |
| T003 | integration | the revision of lean-categories with the category, and its export | 0.5h |
| T001 | contract | the comparison of the export with the catalogue, and the scenarios | 2h |

T002 comes first, because the document is what the author of T001 reads. T003 waits for lean-categories 014 T006 and is the only task that changes a pin. There is one push, after T001. The complete texts are in [records/v1.19.md](records/v1.19.md).

## Choices already made

- No new value form. A morphism is written as its underlying map, an increasing list of positions as a tuple, the added point of a partial map as the element of the second summand of a coproduct.
- A subset is written as the increasing list of its positions. The lexicographic order of the list of all subsets belongs to the wire form and not to the mathematics: Sub_k(X) has no chosen order.
- The refusal of a map that is not injective is an answer of the leaf with the class `invalid`. Injectivity is a statement about values, and values are known to the leaf only.
- The scenarios are written by hand from the laws in the exported files. They are examples for the author of a leaf and do not decide whether a leaf is trusted.

## Failure

If the export or the codecs cannot carry an item, the author reports a contract defect and stops. The library is not changed in this feature. The closing audit has then failed, and cas-dsl T352 names the tasks that follow.
