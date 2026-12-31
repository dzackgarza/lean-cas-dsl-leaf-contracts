/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import CasContract
public import Lean.Util.CollectAxioms
public import Lean.Elab.Command
public meta import Lean.Elab.Command

/-!
# Kernel-axiom audit

Elaborating this module checks every declaration defined in a `CasContract` module against the
standard Lean axiom budget, after `LeanCategories.Tools.AxiomAudit` in `lean-categories`.
Declarations are selected by defining module, not namespace: this package shares the
`CasCatalogue` namespace with `lean-categories`. It is a kernel-assumption audit only; it does not
establish that a Lean statement has the intended mathematical meaning.
-/

open Lean Elab Command

/-- The standard Lean axioms. -/
def permitted : Array Name := #[``propext, ``Classical.choice, ``Quot.sound]

run_cmd do
  let env ← getEnv
  let ours (name : Name) : Bool := match env.getModuleIdxFor? name with
    | some idx => (`CasContract).isPrefixOf env.header.moduleNames[idx.toNat]!
    | none => false
  let names := (env.constants.toList.map Prod.fst |>.filter ours).toArray
  -- The bodies of imported declarations are not in `env` under the module system. This request
  -- imports the same modules with their private data and collects the axioms of all names at once.
  let assumptionsOf ← CollectAxioms.handleRequest
    { imports := env.header.imports, searchPath := (← searchPathRef.get).toArray
      consts := names } {}
  let mut violations : Array (Name × Array Name) := #[]
  for name in names, assumptions in assumptionsOf do
    let unexpected := assumptions.filter (!permitted.contains ·)
    if !unexpected.isEmpty then
      violations := violations.push (name, unexpected.qsort Name.lt)
  if !violations.isEmpty then
    throwError m!"nonstandard axiom dependencies: {violations.toList}"
