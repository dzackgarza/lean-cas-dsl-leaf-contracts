# How a leaf states what it implements

This document is for the author of a leaf: a program that computes operations of a mathematical catalogue with an existing engine. It explains how to say exactly which part of an operation your program covers. You need this document, the directory `api/` of this repository, and the program `cas-peer`. You need no other repository.

Contents: [1 Obligations](#1-obligations) · [2 Regions](#2-regions) · [3 The manifest](#3-the-manifest) · [4 A claim](#4-a-claim) · [5 Restriction to forms](#5-restriction-to-forms) · [6 How an object is placed in a region](#6-how-an-object-is-placed-in-a-region) · [7 The action on maps](#7-the-action-on-maps) · [8 Work in progress](#8-work-in-progress) · [9 Extensions](#9-extensions) · [10 Two backends](#10-two-backends) · [11 Registrations](#11-registrations) · [12 A complete manifest](#12-a-complete-manifest) · [13 The audit](#13-the-audit) · [14 Conformance](#14-conformance) · [15 Refusals](#15-refusals) · [16 Procedure](#16-procedure) · [17 Parallel routes](#17-parallel-routes)

## 1. Obligations

An **obligation** is one operation of the catalogue with its full mathematical domain. Its description is the file `api/obligations/<id>.md`. The file begins with the statement of the mathematical catalogue in plain words, and this statement is all that you need to understand the operation. Its last line names the Lean declaration, for reference only. For the element at a position of an enumerated set the file `api/obligations/046.nth.md` states:

- the **source** `cat.enumeration_preserving_sets`: every set with a chosen enumeration, finite or infinite;
- the **kind**: `functor`, `transformation`, `lift`, `decision` or `construction`;
- the **class of maps** on which it acts, or with which it is compatible, for example `all` or `isos`;
- the **requests** by which it is called, with the wire form of each argument and result. An obligation can have several requests; the product of two sets has four: the set, its two projections, and the map given by a pair of maps;
- the **laws**, for example `X.indexOf(X[k]) = k`;
- one example with its value;
- the regions of the source.

The domain of an obligation is not adapted to an implementation. If your engine handles finite sets only, the obligation still speaks of all sets, and your claim speaks of the finite ones.

An obligation that is marked `derived` is composed of others and has no requests. You do not implement it. The same holds for a construction whose objects are only written into requests.

## 2. Regions

A **region** is a part of the source category that has a published name. The file `api/regions/<category>.txt` lists the regions of a category, the known relations between them, and an example inside and outside each:

```text
regions of cat.enumeration_preserving_sets
  finite    clf.enumeration_preserving_sets.finite     inside RankedFin(3)      outside RankedIntegers()
  infinite  clf.enumeration_preserving_sets.infinite   inside RankedIntegers()  outside RankedFin(3)
  every object is in one of: finite, infinite
  no object is in: finite and infinite
  no map from infinite to finite
classes of maps
  all    every map
  isos   isomorphisms, contained in all
```

A region is a **subcategory with a published name**. It is given by two choices:

- a condition on **objects**. With an object it contains every isomorphic object. The field `on` of a claim names it;
- a **class of maps** between these objects. It contains the identities, and with two maps their composite. The field `arrows` of a claim names it. The class `all` gives the full subcategory. Every category has the classes `all` and `isos`; a category can have others, such as the injective maps of sets.

Consequences:

- "sets that my program can list" is not a region, unless it is published. You cannot introduce a region or a class of maps. If the published ones do not describe where your program stops, ask for one by an issue in lean-categories; until then use [section 5](#5-restriction-to-forms) or claim a smaller region.
- "my program sends only injective maps to a value" is a statement about the class of maps and not about the objects.

If several regions are named together, their intersection is meant.

## 3. The manifest

A leaf has one file `leaves.json`:

```json
{
  "version": 3,
  "backends": [],
  "claims": [],
  "inProgress": [],
  "extensions": [],
  "routes": [],
  "answers": [],
  "registrations": []
}
```

`version` is 3. All eight fields are present, also when they are empty. Another field is an error, and so is an unknown field inside an entry.

An entry of `backends` names a program: `{"name": "sage-sets", "command": "python3", "args": ["backends/sage_sets.py"]}`. The program is started in the directory that contains the manifest. The other lists are explained in the following sections. The schema for editors is `api/manifest-3.schema.json`.

## 4. A claim

```json
{ "obligation": "046.nth",
  "on": { "host": "cat.enumeration_preserving_sets",
          "inside": ["clf.enumeration_preserving_sets.finite"] },
  "arrows": "none",
  "dispatch": "byForm",
  "backend": "sage-sets" }
```

A claim says: for **every** object of the region, the backend answers every request of the obligation, and the answers are the values that the obligation describes.

| Field | Meaning |
| --- | --- |
| `obligation` | the identifier of the obligation |
| `on.host` | the source of the obligation. It is written for the reader and must be exactly the source |
| `on.inside` | a list of regions; the claim holds on their intersection. The empty list is the whole source |
| `on.forms` | optional, [section 5](#5-restriction-to-forms) |
| `arrows` | `none`, or the name of a class of maps, [section 7](#7-the-action-on-maps) |
| `dispatch` | how one knows that an object is in the region, [section 6](#6-how-an-object-is-placed-in-a-region) |
| `backend` | the name of an entry of `backends` |

**Full coverage** is a claim with `"inside": []` and without `forms`. If your program computes the finite and the infinite objects in different ways, two claims, one for each region, state the same coverage.

**"Every object"** means every object that the pinned revision of this repository can express in a request. The objects are built by the constructors listed in `api/regions/<category>.txt`, with all their parameters. If a later revision adds a constructor to the region, your claim includes it as soon as you raise the pin. The conformance scenarios then contain a case for the new constructor, and the claim is corrected before it is published: by an implementation, or by a smaller claim.

Limits of time and memory are not part of a claim. A value that is too large to compute ends in the failure `unavailable`, which is not a wrong answer.

A claim cannot be weakened. There is no field for "mostly", for a confidence, for a known defect, or for a test that is expected to fail. If the program does not cover a region, do not claim it. An unclaimed region is an ordinary state and not a failure of the leaf.

## 5. Restriction to forms

A **form** is the constructor by which an object is given in a request, such as `obj.enumerated_sets.ranked_power`. With

```json
"on": { "host": "cat.enumeration_preserving_sets", "inside": [],
        "forms": ["obj.enumerated_sets.ranked_ordinal", "obj.enumerated_sets.ranked_integers"] }
```

a claim is restricted to objects given in one of these ways. This is a statement about expressions and not about mathematics: an isomorphic object that is given in another way is not covered. The audit therefore never prints a region as `covered` because of such a claim. The region stays `open`, and the forms are listed behind it.

Use `forms` when the engine lacks one constructor of a region, and remove it when the constructor is implemented.

If a constructor has parameters that are objects themselves, the restriction concerns only the outermost constructor.

A claim with `forms` may stand beside a claim of the same backend without `forms`, if no listed constructor can give an object of the other region. Example: one claim of `002.cardinality` on the finite sets, and one with `"inside": []` and the forms `obj.sets.integers` and `obj.sets.rationals`, for which `api/regions/cat.sets.txt` says that they are never finite.

## 6. How an object is placed in a region

A request must reach your backend only for an object in the claimed region. The kernel decides this before it starts a program. The field `dispatch` says by what evidence.

| Value | Evidence |
| --- | --- |
| `"byForm"` | the constructor and its parameters. For each constructor a published fact says for which parameters the object lies in the region: `RankedProduct(E, n)` is finite exactly if `n = 0` or `E` is finite |
| `{"carried": "<region>"}` | the object was built with the property as part of its data, for example as an object of the category of finite sets |
| `{"decided": "<obligation>"}` | another obligation, of kind `decision`, computes whether the object is in the region. Some claim of the manifest must cover it on the whole source |

`byForm` is the usual value. For a claim with `"inside": []` and without `forms` nothing is to be decided: it contains also a map or an object that another request returned and whose data your program keeps.

If no fact exists for a constructor, the object cannot be placed in this region. Your backend still receives the object if your claim contains it in either case. If the answer depends on the missing fact, the statement is refused, and the audit prints the state `undetermined` with the missing fact. Your program is not started to find out, and a failure of your program is never taken as an answer to this question.

A backend does not test whether it is responsible for an object. It does check that the data of a request have the declared form, and answers `malformed` otherwise.

## 7. The action on maps

An obligation of kind `functor` may have requests that compute its value on a map, listed in its file under `on maps`. The cardinality is an example: it sends a bijection `X → Y` to the equality of the two cardinals.

| `arrows` | The claim includes |
| --- | --- |
| `none` | the values at objects |
| the name of a class of maps of the source, such as `isos` or `all` | also the values at every map of this class between two objects of the region |

The classes of a category and the inclusions between them are at the end of `api/regions/<category>.txt`. `arrows` may not exceed the class of the obligation. For an obligation whose file lists no request on maps, `arrows` is `none`; this is so for every obligation of kind `transformation`, `lift`, `decision` and `construction`.

A map from an object of one claim to an object of another claim is **not** covered, even if both claims have `"arrows": "all"`. The value at the map would connect a value computed by one program part with a value computed by another, and nothing says that both represent it in the same way. To cover such maps, make one claim whose region contains both objects.

## 8. Work in progress

```json
"inProgress": [
  { "obligation": "046.nth",
    "on": { "host": "cat.enumeration_preserving_sets",
            "inside": ["clf.enumeration_preserving_sets.infinite"] },
    "backend": "sage-sets",
    "note": "traversal of infinite products" }
]
```

This entry provides nothing and promises nothing. No request is sent, exactly as if it were absent. It is printed by the audit, so that another author sees that the region is being worked on. `note` is a free text for readers. When the implementation is complete, delete the entry and add the claim in the same commit. A region cannot be claimed and in progress at the same time.

## 9. Extensions

For some obligations a theorem states that the values on a region determine all values, together with a way to compute them. Such an obligation has a section `extensions` in its file:

```text
ext.046.nth.finite  from finite to every object  left
  X[k] = X.initialSegment(k + 1)[k]
  needs 046.initial-segment on infinite
```

The formula reads: to find the element at position `k` of any enumerated set, form the finite set of its first `k + 1` elements and take the element at position `k` there. If your backend claims `046.nth` on the finite sets and `046.initial-segment` on the infinite ones, you obtain `046.nth` on all sets by the line

```json
"extensions": [ { "obligation": "046.nth", "extension": "ext.046.nth.finite", "backend": "sage-sets" } ]
```

The last word of the first line is the side of the theorem. `left` means that the value at an object X is determined by the values at the objects of the region that map to X, and `right` that it is determined by those to which X maps. In the example the finite initial segments of X map to X.

You write no program for this. The composition is computed outside of your backend. If what the extension needs is not claimed, the larger region stays open, and the audit names the missing obligation.

An extension that is not published cannot be used. That an operation works on finite sets says in general nothing about infinite ones: the finite subsets of an infinite set are not all of its subsets.

## 10. Two backends

Two claims of the **same** backend for one obligation must not overlap. Two claims of **different** backends may. Then a request in the overlap is refused as `ambiguousRealization`, until the manifest says which backend is used:

```json
"routes": [ { "obligation": "046.nth",
              "on": { "host": "cat.enumeration_preserving_sets",
                      "inside": ["clf.enumeration_preserving_sets.finite"] },
              "backend": "sage-sets" } ]
```

The order of the claims has no meaning. The field `routes` chooses between programs that compute the same value. It does not choose between two meanings of an expression; that is the field `answers` of [section 17](#17-parallel-routes).

## 11. Registrations

An operation that is published as a request and belongs to no obligation is offered by an entry of `registrations`, with the fields `operation`, `input`, `backend`, `category`, `version` and `preferredRoutes` of [api/manifest.md](../api/manifest.md); `version` is 0. A registration covers one form of input and does not appear in the regions of the audit. If the operation belongs to an obligation, a registration is refused: write a claim.

A manifest without the field `version` has the older format 2. It consists of `backends` and `registrations`, and is still admitted. It makes no claims, so its audit shows no covered region.

## 12. A complete manifest

A leaf with one program. It computes the number of elements of a finite set, with its action on bijections; the element at a position and the position of an element for finite enumerated sets; and it works on infinite ones.

```json
{
  "version": 3,
  "backends": [
    { "name": "sage-sets", "command": "python3", "args": ["backends/sage_sets.py"] }
  ],
  "claims": [
    { "obligation": "002.cardinality",
      "on": { "host": "cat.sets", "inside": ["clf.sets.finite"] },
      "arrows": "isos", "dispatch": "byForm", "backend": "sage-sets" },
    { "obligation": "046.nth",
      "on": { "host": "cat.enumeration_preserving_sets",
              "inside": ["clf.enumeration_preserving_sets.finite"] },
      "arrows": "none", "dispatch": "byForm", "backend": "sage-sets" },
    { "obligation": "046.rank",
      "on": { "host": "cat.enumeration_preserving_sets",
              "inside": ["clf.enumeration_preserving_sets.finite"] },
      "arrows": "none", "dispatch": "byForm", "backend": "sage-sets" }
  ],
  "inProgress": [
    { "obligation": "046.nth",
      "on": { "host": "cat.enumeration_preserving_sets",
              "inside": ["clf.enumeration_preserving_sets.infinite"] },
      "backend": "sage-sets", "note": "traversal of infinite products" }
  ],
  "extensions": [],
  "routes": [],
  "answers": [],
  "registrations": []
}
```

## 13. The audit

`cas-peer audit leaves.json` checks the manifest and prints for every published obligation what the manifest covers. It starts no backend. For the manifest above, with the option `--claimed`, which leaves out the obligations that the manifest does not mention:

```text
audit leaves.json  format 3  vocabulary 4c1e9a02  contract 7d20b6f1
002.cardinality  functor  on cat.sets
  objects  finite    covered  sage-sets  byForm
  objects  infinite  open     -          witness ℤ
  arrows   finite -> finite      covered  sage-sets  isos
  arrows   infinite -> infinite  open     -
  residual: infinite
046.nth  transformation  on cat.enumeration_preserving_sets
  objects  finite    covered      sage-sets  byForm
  objects  infinite  in-progress  sage-sets  note: traversal of infinite products; witness RankedIntegers()
  residual: infinite
046.rank  transformation  on cat.enumeration_preserving_sets
  objects  finite    covered  sage-sets  byForm
  objects  infinite  open     -          witness RankedIntegers()
  residual: infinite
summary: obligations 22  complete 0  partial 3  none 19  cells 66  covered 3  in-progress 1  open 62  undetermined 0  doubly-covered 0
```

The two numbers in the first line are the revisions of the published vocabulary and of this repository. The regions of a category divide its objects into **cells**; for two regions that exclude each other and cover everything these are the regions themselves. The **residual** is the list of cells that are not covered. A derived obligation is shown by one line `<id>  derived from <ids>`, and a construction without a request by one line `<id>  no request`. `<ids>` are the obligations whose requests occur in the published body of the derived one after the bodies of all derived operations are inserted, sorted by identifier. If there is none, because the operation only returns a part of its argument, the line is `<id>  no request`.

| State | Meaning |
| --- | --- |
| `covered` | a claim or an extension contains the cell |
| `in-progress` | not covered, and marked as in progress |
| `open` | not covered. If an object of the cell is known, it is shown as `witness` |
| `undetermined` | a published fact is missing that would place the objects |
| `empty` | it is proved that the cell has no object, or that there are no such maps |

The last line shows which share of the interface the leaf serves. It always counts all published obligations that have a request, also with `--claimed`. An obligation is `complete` if its residual is `none` and none of its lines `arrows` is open or undetermined, `none` if no cell is covered, and `partial` otherwise. The numbers of cells count the lines `objects` of all these obligations. The numbers in the example are those of the interface of version 1 at milestone v1.11, with 22 obligations; they grow with the interface.

If the manifest has entries in `answers`, one line for each stands before the summary: `answer  <category>  <pair>  <the answer>`.

The exit status is 0 if the manifest is admitted, whatever the residual is.

## 14. Conformance

```console
$ cas-peer run --manifest leaves.json tests/scenarios/laws
```

starts your backends and sends the requests of the scenarios. There are scenarios for each law, for each example, and for each constructor of each region. A scenario whose object no claim covers is printed as `skipped (unclaimed)`. All others must be `ok`. Each step goes to the backend that the manifest selects for it. If a value that one backend keeps in its process would have to go to another one, the scenario is printed as `skipped (two backends)`. A scenario checks a few values and the form of the answers. It does not prove a claim.

Whether the claims are true is tested elsewhere, by a suite of mathematical statements that is not derived from any leaf. It reports each claim as failing, as not reached by a test, or as without a counterexample in a number of tests. A failure there on a claimed region is a defect of the leaf. Correct the program, or withdraw the claim.

## 15. Refusals

A manifest is admitted as a whole or not at all. The first defect is printed as `<code> <position>: <message>`, for example

```text
E3 claims[1].on.inside[0]: unknown region clf.enumeration_preserving_sets.small on cat.enumeration_preserving_sets; published regions: finite, infinite
```

| Code | Message | What to do |
| --- | --- | --- |
| E1 | `unknown obligation <id>` | look up the identifier in `api/obligations/` |
| E2 | `host <h> is not the source <C> of <id>` | copy the source from the file of the obligation |
| E3 | `unknown region <κ> on <h>; published regions: <list>` | use a published region |
| E4 | `no extension <e> of <id>` | only published extensions exist |
| E5 | `unknown class of maps <a> on <C>; published classes: <list>`, or `arrows <a> exceeds <class> of <id>`, or `<id> has no request on maps` | use a smaller published class, or `none` |
| E6 | `no form fact places an object in <κ>` | use other evidence, or ask for the fact |
| E7 | `<id'> does not decide <κ>`, or `<id'> is not claimed on <h>` | claim the deciding obligation |
| E8 | `overlaps claims[<i>] on <cell>` | make the regions of the two claims of one backend disjoint |
| E9 | `already claimed: <cell>` | delete the entry of `inProgress` |
| E10 | `backend <b> does not claim <id> on <κ>` | an extension starts from a claim on its base region |
| E11 | `operation <op> belongs to obligation <id>` | replace the registration by a claim |
| E12 | `<id> is derived from <ids>`, or `<id> has no request` | claim the obligations that are listed |
| E13 | `pair <id> of <category> has no answer` | read `api/routes/<category>.txt` and add an entry to `answers`, [section 17](#17-parallel-routes) |
| E14 | `answer differs from the published answer <a>` | delete the entry; the published answer holds |

A file that is not of the declared JSON form is refused with `malformed <position>: <message>`.

## 16. Procedure

1. Read `api/obligations/<id>.md` and `api/regions/<category>.txt`.
2. Decide on which published regions your program will compute **every** object. Write an entry in `inProgress` for the rest that you plan.
3. Write the program with the binding of this repository, and run the scenarios of the obligation.
4. Add the claim. If it is your first claim on this category, read `api/routes/<category>.txt` and answer the pairs that are marked `open` ([section 17](#17-parallel-routes)). Run `cas-peer audit leaves.json` and read the residual. It must be what you expect.
5. Run `cas-peer run --manifest leaves.json tests/scenarios/laws` and commit the program and the manifest together.

Two examples of the decision in step 2. *The engine computes with finite sets of at most 10⁶ elements.* Claim the region of finite sets: the bound is one of time and memory. *The engine has no symmetric groups, but all other finite sets that can be expressed.* Do not claim the region of finite sets. Claim the other constructors with `forms`, and mark the finite region of the symmetric groups as in progress if you work on it.

## 17. Parallel routes

An object of one category is often an object of another one in more than one way. A ring is a monoid by its addition and by its multiplication. An algebra over R has an additive group as a module and one as a ring, and these are the same group. If an expression names only the object and the category in which it is wanted, the reader must know which way is meant. Whoever offers a category answers this question once for every pair of ways.

A **route** is a composite of published functors that may be inserted without being named. A **pair** consists of two routes from a category to the same target that are not known to agree. You **offer** a category if you claim an obligation whose source is this category. The file `api/routes/<category>.txt` lists every pair that starts at the category. For each pair it prints

- its identifier, the target, and the two routes as functors in the order in which they are applied;
- what each route does with an object X and with a map f : X → Y;
- `answered`, with the published answer, or `open`, with the three possible answers and what each of them needs.

Example: every algebra A over R is a module over R, and through its ring it is a module over itself. Both modules are in use.

```text
pair.associative_algebras.modules_total  to cat.modules_total  open
  An algebra A over R is a module over R, and through its ring it is a module over A.
  route 0  ModuleOverScalars()
    fun.algebras.to_module       A ↦ A as an R-module    f ↦ f
    fun.modules.fibre_inclusion  M ↦ (R, M)              f ↦ (id_R, f)
  route 1  ModuleOverItself()
    fun.algebras.to_ring      A ↦ A as a ring                                    f ↦ f
    fun.rings.regular_module  S ↦ (S, S), the ring as a left module over itself  f ↦ (f, f)
```

You write an answer only for the pairs that are `open`:

```json
"answers": [
  { "of": "<category>", "pair": "<id>", "answer": { "prefer": "<route name>" } }
]
```

| `answer` | Say this if | What you must know | Effect |
| --- | --- | --- | --- |
| `{"cell": "<id>"}` | the two routes have one meaning | for every X a bijection `c_X` from the first value to the second that is an isomorphism in the target, with `H(f) ∘ c_X = c_Y ∘ G(f)` for every map `f : X → Y` | either route is used, and values move from one to the other by `c_X` |
| `{"prefer": "<route name>"}` | the routes differ, and every reader means the same one of them | nothing to prove | an expression without a name means this route. The other route is still available by its name |
| `{"distinct": ["<name>", "<name>"]}` | the routes differ, and both are in use | nothing to prove | an expression without a name is refused, and the two names select the routes, in the order of the page |

- A cell states an equality of two operations. It is admitted only if lean-categories has published it with a proof. If you know the bijection and it is not published, write its components in words in an issue of lean-categories, as for a missing region. Until it is published, answer with one of the other two forms.
- `prefer` and `distinct` take effect at once. The audit prints them. With the next publication of lean-categories the answer becomes a published one for everybody, and your entry can be deleted.
- A pair that is marked `follows from <pair>` is a longer composite of another pair and has its answer. It needs no entry.
- An entry for a pair with a published answer must agree with it, otherwise the manifest is refused with E14. A pair that is `open` and has no entry is refused with E13. An entry for a category that you do not offer, for an unknown pair, or with an unknown route name is `malformed`.
- Your program never chooses between two routes. If an operation depends on the choice, the request contains the name of the route.
