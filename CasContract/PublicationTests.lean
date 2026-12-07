module

import CasContract.Publication
meta import CasContract.Publication
import LeanCategories.Catalogue
meta import LeanCategories.Catalogue

open Lean CasCatalogue

run_cmd do
  let state ← Lean.Elab.Command.liftTermElabM semanticState
  let categoryId (e : CategoryExpr) : String :=
    match (CategoryIdentity.encode e).getObjValAs? String "id" with
    | .ok id => id | .error _ => ""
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
    unless port.payload.shape == (match method.shape with
        | .object => "object" | .isoInvariant => "isoInvariant") do
      throwError "a published port reports the wrong method shape"
    unless port.payload.callable.toString == functor.declaration.toString &&
        port.payload.realization.toString == functor.realization.toString do
      throwError "a published port does not carry the resolved functor callable"
    unless port.payload.domain == categoryId functor.source &&
        port.payload.result == categoryId functor.target do
      throwError "a published port does not carry the resolved domain and result"
    unless port.payload.sourceNote.startsWith "specs/001-sets/spec.md" do
      throwError "a published port does not cite its category-local source"
  for edge in structuralEdges do
    let (source, label, target) := edge
    let found := state.categories.any fun row =>
      state.edgesFrom row.expression |>.any fun e =>
        categoryId e.source == source && target == categoryId e.target &&
          label == (match e.ref with
            | .functor id => id.raw
            | .classifierForget id => id.raw
            | .constructMap constructor _ => constructor.raw)
    unless found do throwError s!"generated edge {source} --{label}--> {target} is absent from the catalogue"
  for entry in operationBindings do
    unless state.operations.any (fun o => o.category.raw == entry.1 && o.name == entry.2) do
      throwError s!"generated binding {entry.1} / {entry.2} is absent from the catalogue"
  let labelOf : EdgeRef → String
    | .functor id => id.raw
    | .classifierForget id => id.raw
    | .constructMap constructor _ => constructor.raw
  for (receiver, label, name) in
      #[("cat.groups", "fun.groups.monoid", "·"),
        ("cat.rings", "fun.rings.multiplicative_monoid", "·")] do
    let edges := state.categories.filterMap fun row =>
      (state.edgesFrom row.expression).findSome? fun e =>
        if categoryId e.source == receiver && labelOf e.ref == label then some e else none
    let some edge := edges[0]?
      | throwError s!"the catalogue has no structural edge {label} from {receiver}"
    let route : Route := ⟨.atom ⟨receiver⟩, edge.target, #[edge]⟩
    let resolved := state.isFirstOperationBindingRoute name route
    let generated := survives receiver #[label] name
    unless resolved == generated do
      throwError s!"the generated route relation says {generated} for {name} on {receiver} via {label}, the resolver says {resolved}"
  if survives "cat.groups" #["fun.groups.monoid"] "·" then pure () else
    throwError "the registered operation · has no surviving route from cat.groups, so the positive case is not separating"
  if survives "cat.rings" #["fun.rings.multiplicative_monoid"] "·" then
    throwError "the shadowed route from cat.rings was accepted"
