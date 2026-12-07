module

import CasContract.Publication
meta import CasContract.Publication
import LeanCategories.Catalogue
meta import LeanCategories.Catalogue

open Lean CasCatalogue

run_cmd do
  let state ← Lean.Elab.Command.liftTermElabM semanticState
  let categoryOf (e : CategoryExpr) : String :=
    match (CategoryIdentity.encode e).getObjValAs? String "id" with
    | .ok id => id | .error _ => ""
  let matchExpr (a b : CategoryExpr) : Bool := a.syntacticEq b
  let some method := state.methods.find? (·.id.raw == "meth.cardinality")
    | throwError "the catalogue registers no meth.cardinality"
  let some functor := state.functor? method.functor
    | throwError "the cardinality method names no registered functor"
  for port in publishedPorts do
    unless port.category.syntacticEq method.owner do
      throwError "a published cardinality port is not owned by the method owner"
    unless port.operation == method.name && port.payload.surface == method.name &&
        port.payload.methodId == method.id.raw do
      throwError "a published port does not name the registered cardinality method"
    unless port.payload.owner.syntacticEq method.owner do
      throwError "a published port does not carry the method owner expression"
    unless port.payload.functor.source.syntacticEq functor.source &&
        port.payload.functor.target.syntacticEq functor.target do
      throwError "a published port does not carry the resolved functor endpoints"
    unless port.payload.functor.declaration == functor.declaration &&
        port.payload.functor.realization == functor.realization do
      throwError "a published port does not carry the resolved functor action"
    let some form := state.objects.find? (·.id.raw == port.payload.inputId)
      | throwError "a published port names an input form the catalogue does not have"
    unless port.payload.inputDeclaration == form.declaration &&
        port.payload.inputExpression.syntacticEq (.atom form.category) do
      throwError "a published port does not carry the checked input object"
  let liveEdges := state.categories.flatMap fun row => state.edgesFrom row.expression
  unless liveEdges.size == structuralEdges.size do
    throwError s!"the generated edge table has {structuralEdges.size} rows, the catalogue has {liveEdges.size}"
  for edge in structuralEdges do
    unless liveEdges.any (fun live => matchExpr live.source edge.1 && live.ref == edge.2.1 &&
        matchExpr live.target edge.2.2) do
      throwError "a generated structural edge is absent from the catalogue"
  for entry in operationBindings do
    unless state.operations.any (fun o => matchExpr (.atom o.category) entry.1 && o.name == entry.2) do
      throwError s!"the generated binding {entry.2} is absent from the catalogue"
  let everyName := state.operations.map (·.name)
  let names := everyName.foldl (fun acc name => if acc.contains name then acc else acc.push name) #[]
  let mut compared := 0
  for receiver in state.categories do
    let edges := state.edgesFrom receiver.expression
    for edge in edges do
      let refs := #[edge.ref]
      for name in names do
        let route : Route := ⟨edge.source, edge.target, #[edge]⟩
        let resolved := state.isFirstOperationBindingRoute name route
        let generated := survivingRoute name receiver.expression refs
        unless resolved == generated do
          throwError s!"route disagreement for {name} on {categoryOf receiver.expression} via the edge to {categoryOf edge.target}: resolver {resolved}, generated {generated}"
        compared := Nat.succ compared
  logInfo m!"route relation agrees with the resolver on {compared} (edge, name) pairs"
