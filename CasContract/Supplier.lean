module

public import CasContract.Interface
public import CasContract.DomainVersions
public import LeanCategories.Catalogue

public section

open Lean

namespace CasCatalogue

/-- A checked restriction of a published input form: the refining object, the classifier-forget
    route to the base form, and the identification declaration that carries it. -/
structure InputRestriction where
  refinedBy : String
  declaration : Name
  route : Array String
  identification : Name
  deriving Repr

/-- The resolved checked rows a published port carries: the registered method, its typed functor
    action, the checked input restriction, and the registered cardinal result representation. -/
structure PortPayload where
  method : MethodEntry
  functor : FunctorEntry
  input : ObjectEntry
  restriction : Option InputRestriction
  resultLiteral : Option Name
  version : Nat
  deriving Repr

/-- The runtime catalogue environment, imported with persistent extensions finalized. -/
unsafe def runtimeEnvironment : IO Environment := do
  Lean.initSearchPath (← Lean.findSysroot)
  Lean.enableInitializersExecution
  Lean.importModules #[{ module := `LeanCategories.Catalogue }] {} 0 #[] true (loadExts := true)

/-- The validated registry of that environment. -/
unsafe def runtimeState : IO SemanticState := do
  let env ← runtimeEnvironment
  let (state, _) ← (semanticState).toIO
    { fileName := "<cas-peer>", fileMap := default } { env := env }
  return state

/-- The checked restriction of a base input form, if the registry registers a refined object. -/
def refinement (_base : String) (row : Option ObjectEntry) : Option InputRestriction :=
  match row with
  | none => none
  | some entry =>
    match entry.refines with
    | none => some { refinedBy := entry.id.raw
                     declaration := entry.declaration
                     route := #[]
                     identification := entry.declaration }
    | some refinement =>
      some { refinedBy := entry.id.raw
             declaration := entry.declaration
             route := refinement.route.map (fun edge => edge.label)
             identification := refinement.identification }

/-- Publish one port per category-local domain entry, refusing any form whose checked object,
    declaration or owning method the registry does not confirm. -/
def publishedPorts (state : SemanticState) : Except String (Array (InterfacePort PortPayload)) := do
  let some method := state.methods.find? (·.id.raw == "meth.cardinality")
    | throw "the registry registers no meth.cardinality"
  let some functor := state.functor? method.functor
    | throw "the cardinality method names no registered functor"
  let mut ports : Array (InterfacePort PortPayload) := #[]
  for domain in domainEntries do
    let some base := state.objects.find? (·.id.raw == domain.form)
      | throw s!"the registry registers no {domain.form} form"
    unless base.declaration.toString == domain.declaration.toString do
      throw s!"the pinned domain for {domain.form} names a different declaration"
    let refined := state.objects.find? fun row =>
      match row.refines with
      | some refinement => refinement.base.raw == domain.form
      | none => false
    let input := refined.getD base
    let restriction : Option InputRestriction :=
      refinement s!"{domain.form}" refined
    let resultLiteral :=
      (state.literals.find? (fun literal => literal.id.raw == "lit.cardinals")).map
        (·.denotation)
    ports := ports.push
      { category := method.owner, version := domain.version, operation := method.name
        input := base.id.raw,
        payload := { method, functor, input, restriction, resultLiteral
                     version := domain.version } }
  return ports

/-- Resolve a declared receiver identifier to its exact registered category expression. -/
def receiver? (state : SemanticState) (identifier : String) : Option CategoryExpr :=
  (state.categories.find? (·.id.raw == identifier)).map (·.expression)

/-- Resolve one declared label to the registered structural edge leaving `current`, using the
    registry's own spelling of each typed edge identity: `id`, `forget[id]` and `ctor(inner)`. -/
def step? (state : SemanticState) (current : CategoryExpr) (label : String) :
    Option StructuralEdge :=
  (state.edgesFrom current).find? fun edge => edge.ref.label == label

/-- Admit a preferred route by the registered surviving-binding relation on the full route. -/
def publicationRoute (state : SemanticState) : InterfacePort PortPayload → PreferredRoute →
    Except String Unit :=
  fun _ route => do
    let some source := receiver? state route.receiver
      | throw s!"unknown receiver identifier {route.receiver}"
    let mut current := source
    let mut steps : Array StructuralEdge := #[]
    for label in route.route do
      let some edge := step? state current label
        | throw s!"no registered structural edge labelled {label} leaving {route.receiver}"
      steps := steps.push edge
      current := edge.target
    unless state.isFirstOperationBindingRoute route.name ⟨source, current, steps⟩ do
      throw s!"no surviving binding of {route.name} on {route.receiver} along {route.route}"

end CasCatalogue
