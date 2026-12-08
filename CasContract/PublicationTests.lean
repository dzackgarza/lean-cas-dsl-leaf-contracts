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
  let mut checked := 0
  for row in state.categories do
    for edge in state.edgesFrom row.expression do
      for witness in routeWitnesses do
        if witness.source.syntacticEq edge.source && witness.ref == edge.ref then
          let route : Route := ⟨edge.source, edge.target, #[edge]⟩
          let resolved := state.isFirstOperationBindingRoute witness.surface route
          unless resolved == witness.survives do
            throwError s!"witness for {witness.surface} on {categoryOf edge.source} says {witness.survives}, the resolver says {resolved}"
          checked := Nat.succ checked
  logInfo m!"route witness table agrees with the resolver on {checked} rows"
