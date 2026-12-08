module
import CasContract.Interface
meta import CasContract.Interface
import CasContract.DomainVersions
meta import CasContract.DomainVersions
import LeanCategories.Catalogue
meta import LeanCategories.Catalogue
import LeanCategories.Catalogue.Semantics.Foundation.Objects
meta import LeanCategories.Catalogue.Semantics.Foundation.Objects
open Lean Elab Command CasCatalogue

namespace PublicationSource

mutual

partial def parameter : ParameterExpr → String
  | .variable id => s!"(.variable ⟨{repr id.raw}⟩)"
  | .apply op a => s!"(.apply ⟨{repr op.raw}⟩ {parameter a})"
  | .apply2 op a b => s!"(.apply2 ⟨{repr op.raw}⟩ {parameter a} {parameter b})"
  | .apply3 op a b c => s!"(.apply3 ⟨{repr op.raw}⟩ {parameter a} {parameter b} {parameter c})"

partial def argument : ConstructorArg → String
  | .category value => s!"(.category {expression value})"
  | .object id => s!"(.object ⟨{repr id.raw}⟩)"
  | .functor id => s!"(.functor ⟨{repr id.raw}⟩)"

partial def expression : CategoryExpr → String
  | .atom id => s!"(.atom ⟨{repr id.raw}⟩)"
  | .opaque id => s!"(.opaque ⟨{repr id.raw}⟩)"
  | .familyTotal id => s!"(.familyTotal ⟨{repr id.raw}⟩)"
  | .classifierTotal id => s!"(.classifierTotal ⟨{repr id.raw}⟩)"
  | .familyApp id args =>
    s!"(.familyApp ⟨{repr id.raw}⟩ #[{", ".intercalate (args.toList.map parameter)}])"
  | .construct id args =>
    s!"(.construct ⟨{repr id.raw}⟩ #[{", ".intercalate (args.toList.map argument)}])"
  | .refine base id => s!"(.refine {expression base} ⟨{repr id.raw}⟩)"

end

def q {α : Type} [Repr α] (value : α) : String := (repr value).pretty

def edgeRef : EdgeRef → String
  | .functor id => "(.functor ⟨" ++ q id.raw ++ "⟩)"
  | .classifierForget id => "(.classifierForget ⟨" ++ q id.raw ++ "⟩)"
  | .constructMap constructor inner =>
    "(.constructMap ⟨" ++ q constructor.raw ++ "⟩ " ++ edgeRef inner ++ ")"

def label : EdgeRef → String
  | .functor id => id.raw
  | .classifierForget id => id.raw
  | .constructMap constructor _ => constructor.raw

end PublicationSource

run_cmd do
  let text ← liftTermElabM do
    let state ← semanticState
    let some method := state.methods.find? (·.id.raw == "meth.cardinality")
      | throwError "the catalogue registers no meth.cardinality"
    let some functor := state.functor? method.functor
      | throwError "the cardinality method names no registered functor"
    let published (form : String) : TermElabM (ObjectEntry × Nat) := do
      let some entry := state.objects.find? (·.id.raw == form)
        | throwError "the catalogue has no registered {form} form"
      let some domain := domainEntries.find? (·.form == form)
        | throwError "the pinned category-local source publishes no domain for {form}"
      unless domain.declaration.toString == entry.declaration.toString do
        throwError "the pinned domain for {form} names a different declaration"
      return (entry, domain.version)
    let (fin, finVersion) ← published "obj.sets.fin"
    let (integers, integersVersion) ← published "obj.sets.integers"
    let shapeName := match method.shape with
      | .object => "object" | .isoInvariant => "isoInvariant"
    let port (form : ObjectEntry) (version : Nat) : String :=
      "  ⟨" ++ PublicationSource.expression method.owner ++ ", " ++ toString version ++ ", " ++
        PublicationSource.q method.name ++ ", " ++ PublicationSource.q form.id.raw ++ ", " ++
        "{ methodId := " ++ PublicationSource.q method.id.raw ++ ", " ++
        "surface := " ++ PublicationSource.q method.name ++ ", " ++
        "shape := " ++ PublicationSource.q shapeName ++ ", " ++
        "owner := " ++ PublicationSource.expression method.owner ++ ", " ++
        "functorId := " ++ PublicationSource.q method.functor.raw ++ ", " ++
        "functor := ⟨" ++ PublicationSource.expression functor.source ++ ", " ++
          PublicationSource.expression functor.target ++ ", " ++
          PublicationSource.q functor.declaration.toString ++ ".toName, " ++
          PublicationSource.q functor.realization.toString ++ ".toName⟩, " ++
        "inputId := " ++ PublicationSource.q form.id.raw ++ ", " ++
        "inputExpression := " ++ PublicationSource.expression (.atom form.category) ++ ", " ++
        "inputDeclaration := " ++ PublicationSource.q form.declaration.toString ++ ".toName }⟩"
    let ports : Array String := #[port fin finVersion, port integers integersVersion]
    let mut edges : Array String := #[]
    for row in state.categories do
      for edge in state.edgesFrom row.expression do
        edges := edges.push <| "  (" ++ PublicationSource.expression edge.source ++ ", " ++
          PublicationSource.edgeRef edge.ref ++ ", " ++
          PublicationSource.expression edge.target ++ ")"
    let mut rows : Array String := #[]
    for row in state.categories do
      rows := rows.push <| "  (" ++ PublicationSource.q row.id.raw ++ ", " ++
        PublicationSource.expression row.expression ++ ")"
    let surfaceNames : Array String :=
      state.operations.foldl (fun acc o =>
        if acc.contains o.name then acc else acc.push o.name) #[]
    let mut verdicts : Array String := #[]
    for row in state.categories do
      for edge in state.edgesFrom row.expression do
        let route : Route := ⟨edge.source, edge.target, #[edge]⟩
        for name in surfaceNames do
          let survives := state.isFirstOperationBindingRoute name route
          verdicts := verdicts.push <| "  { source := " ++
            PublicationSource.expression edge.source ++ ", ref := " ++
            PublicationSource.edgeRef edge.ref ++ ", surface := " ++
            PublicationSource.q name ++ ", survives := " ++
            (if survives then "true" else "false") ++ " }"
    let body :=
      "module\n\npublic import CasContract.Interface\n" ++
      "public import LeanCategories.Catalogue\n\npublic section\n\nopen Lean\n\n" ++
      "namespace CasCatalogue\n\n" ++
      "structure FunctorAction where\n  source : CategoryExpr\n  target : CategoryExpr\n" ++
      "  declaration : Name\n  realization : Name\n  deriving Repr\n\n" ++
      "structure PortPayload where\n  methodId : String\n  surface : String\n  shape : String\n" ++
      "  owner : CategoryExpr\n  functorId : String\n  functor : FunctorAction\n" ++
      "  inputId : String\n  inputExpression : CategoryExpr\n  inputDeclaration : Name\n" ++
      "  deriving Repr\n\n" ++
      "def publishedPorts : Array (InterfacePort PortPayload) := #[\n" ++
      ",\n".intercalate ports.toList ++ "]\n\n" ++
      "def structuralEdges : Array (CategoryExpr × EdgeRef × CategoryExpr) := #[\n" ++
      ",\n".intercalate edges.toList ++ "]\n\n" ++
      "def edgeLabel : EdgeRef → String\n" ++
      "  | .functor id => id.raw\n" ++
      "  | .classifierForget id => id.raw\n" ++
      "  | .constructMap constructor _ => constructor.raw\n\n" ++
      "structure RouteWitness where\n  source : CategoryExpr\n  ref : EdgeRef\n" ++
      "  surface : String\n  survives : Bool\n  deriving Repr\n\n" ++
      "def routeWitnesses : Array RouteWitness := #[\n" ++
      ",\n".intercalate verdicts.toList ++ "]\n\n" ++
      "def decodeReceiver : String → Option CategoryExpr\n" ++
      "  | \"cat.sets\" => some (.atom ⟨\"cat.sets\"⟩)\n" ++
      "  | \"cat.groups\" => some (.atom ⟨\"cat.groups\"⟩)\n" ++
      "  | \"cat.rings\" => some (.atom ⟨\"cat.rings\"⟩)\n" ++
      "  | \"cat.monoids\" => some (.atom ⟨\"cat.monoids\"⟩)\n" ++
      "  | \"cat.semirings\" => some (.atom ⟨\"cat.semirings\"⟩)\n" ++
      "  | \"cat.magmas\" => some (.atom ⟨\"cat.magmas\"⟩)\n" ++
      "  | \"cat.commutative_rings\" => some (.atom ⟨\"cat.commutative_rings\"⟩)\n" ++
      "  | \"cat.commutative_monoids\" => some (.atom ⟨\"cat.commutative_monoids\"⟩)\n" ++
      "  | \"cat.division_rings\" => some (.atom ⟨\"cat.division_rings\"⟩)\n" ++
      "  | _ => none\n\n" ++
      "def decodeEdge (receiver : CategoryExpr) (label : String) : Option EdgeRef :=\n" ++
      "  (structuralEdges.filterMap fun edge =>\n" ++
      "    if edge.1.syntacticEq receiver && edgeLabel edge.2.1 == label\n" ++
      "    then some edge.2.1 else none)[0]?\n\n" ++
      "def survives (receiver : CategoryExpr) (ref : EdgeRef) (name : String) : Bool :=\n" ++
      "  match routeWitnesses.find? (fun w => w.source.syntacticEq receiver &&\n" ++
      "      w.ref == ref && w.surface == name) with\n" ++
      "  | some witness => witness.survives\n" ++
      "  | none => false\n\n" ++
      "def publicationRoute (_port : InterfacePort PortPayload)\n" ++
      "    (route : PreferredRoute) : Except String Unit := do\n" ++
      "  let some receiver := decodeReceiver route.receiver\n" ++
      "    | throw s!\"unknown receiver identifier {route.receiver}\"\n" ++
      "  let mut current := receiver\n" ++
      "  let mut refs : Array EdgeRef := #[]\n" ++
      "  for label in route.route do\n" ++
      "    let some ref := decodeEdge current label\n" ++
      "      | throw s!\"no edge labelled {label} from {route.receiver}\"\n" ++
      "    refs := refs.push ref\n" ++
      "    current := (structuralEdges.find? (fun edge =>\n" ++
      "      edge.1.syntacticEq current && edge.2.1 == ref)).map (·.2.2) |>.getD current\n" ++
      "  unless refs.size == 1 && survives receiver refs[0]! route.name do\n" ++
      "    throw s!\"no surviving binding of {route.name} on {route.receiver} along {route.route}\"\n\n" ++
      "end CasCatalogue\n"
    return body
  IO.FS.writeFile "CasContract/Publication.lean" text
  logInfo m!"wrote CasContract/Publication.lean ({text.length} bytes)"
