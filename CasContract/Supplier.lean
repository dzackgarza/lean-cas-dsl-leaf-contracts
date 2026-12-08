module

public import CasContract.Interface
public import CasContract.DomainVersions
public import LeanCategories.Catalogue

public section

open Lean

namespace CasCatalogue

/-- The resolved checked rows a published port carries: the registered method, its typed functor
    action, and the checked input object with its declared domain and result. -/
structure PortPayload where
  method : MethodEntry
  functor : FunctorEntry
  input : ObjectEntry
  version : Nat
  domainClass : String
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

/-- Publish one port per category-local domain entry, refusing any form whose checked object,
    declaration or owning method the registry does not confirm. -/
def publishedPorts (state : SemanticState) : Except String (Array (InterfacePort PortPayload)) := do
  let some method := state.methods.find? (·.id.raw == "meth.cardinality")
    | throw "the registry registers no meth.cardinality"
  let some functor := state.functor? method.functor
    | throw "the cardinality method names no registered functor"
  let mut ports : Array (InterfacePort PortPayload) := #[]
  for domain in domainEntries do
    let some input := state.objects.find? (·.id.raw == domain.form)
      | throw s!"the registry registers no {domain.form} form"
    unless input.declaration.toString == domain.declaration.toString do
      throw s!"the pinned domain for {domain.form} names a different declaration"
    ports := ports.push
      { category := method.owner, version := domain.version, operation := method.name
        input := input.id.raw,
        payload := { method, functor, input, version := domain.version
                     domainClass := domain.domainClass } }
  return ports

/-- Resolve a declared receiver identifier to its exact registered category expression. -/
def receiver? (state : SemanticState) (identifier : String) : Option CategoryExpr :=
  (state.categories.find? (·.id.raw == identifier)).map (·.expression)

/-- Resolve one declared label to the registered structural edge leaving `current`. -/
def edgeLabel : EdgeRef → String
  | .functor id => id.raw
  | .classifierForget id => id.raw
  | .constructMap constructor _ => constructor.raw

def step? (state : SemanticState) (current : CategoryExpr) (label : String) :
    Option StructuralEdge :=
  (state.edgesFrom current).find? fun edge => edgeLabel edge.ref == label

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
