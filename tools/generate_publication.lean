module
import CasContract.Interface
meta import CasContract.Interface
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
    let some fin := state.objects.find? (·.id.raw == "obj.sets.fin")
      | throwError "the catalogue has no registered obj.sets.fin form"
    let some integers := state.objects.find? (·.id.raw == "obj.sets.integers")
      | throwError "the catalogue has no registered obj.sets.integers form"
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
    let ports : Array String := #[port fin 1, port integers 2]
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
    let mut bindings : Array String := #[]
    for operation in state.operations do
      bindings := bindings.push <| "  (" ++ PublicationSource.q operation.category.raw ++ ", " ++
        PublicationSource.q operation.name ++ ")"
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
      "def operationBindings : Array (CategoryExpr × String) := #[\n" ++
      ",\n".intercalate bindings.toList ++ "]\n\n" ++
      "def edgeLabel : EdgeRef → String\n" ++
      "  | .functor id => id.raw\n" ++
      "  | .classifierForget id => id.raw\n" ++
      "  | .constructMap constructor _ => constructor.raw\n\n" ++
      "structure CategoryRow where\n  id : String\n  expression : CategoryExpr\n" ++
      "  deriving Repr\n\n" ++
      "def categoryRows : Array CategoryRow := #[
" ++
      ",\n".intercalate rows.toList ++ "]\n\n" ++
      "def ownerId? (owner : CategoryExpr) : Option String :=\n" ++
      "  match categoryRows.filter (fun row => row.expression.syntacticEq owner) with\n" ++
      "  | #[row] => some row.id\n" ++
      "  | _ => none\n\n" ++
      "def binds (owner : CategoryExpr) (name : String) : Bool :=\n" ++
      "  match ownerId? owner with\n" ++
      "  | none => false\n" ++
      "  | some id => operationBindings.any fun entry => entry.1 == id && entry.2 == name\n\n" ++
      "def edgeFrom? (current : CategoryExpr) (ref : EdgeRef) : Option CategoryExpr :=\n" ++
      "  (structuralEdges.find? fun edge => edge.1.syntacticEq current && edge.2.1 == ref).map (·.2.2)\n\n" ++
      "def routeTarget? (source : CategoryExpr) (refs : Array EdgeRef) : Option CategoryExpr :=\n" ++
      "  refs.foldlM (fun current ref => edgeFrom? current ref) source\n\n" ++
      "def survivingRoute (name : String) (source : CategoryExpr)\n" ++
      "    (refs : Array EdgeRef) : Bool :=\n" ++
      "  match routeTarget? source refs with\n" ++
      "  | none => false\n" ++
      "  | some reached =>\n" ++
      "    binds reached name &&\n" ++
      "      (List.range refs.size).all fun i =>\n" ++
      "        match routeTarget? source (refs.extract 0 i) with\n" ++
      "        | none => true\n" ++
      "        | some earlier => !binds earlier name\n\n" ++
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
      "def publicationRoute (port : InterfacePort PortPayload)\n" ++
      "    (route : PreferredRoute) : Except String Unit := do\n" ++
      "  let some receiver := decodeReceiver route.receiver\n" ++
      "    | throw s!\"unknown receiver identifier {route.receiver}\"\n" ++
      "  unless port.payload.owner.syntacticEq port.category do\n" ++
      "    throw s!\"the published port disagrees with its own owner\"\n" ++
      "  let mut refs : Array EdgeRef := #[]\n" ++
      "  for label in route.route do\n" ++
      "    let some ref := decodeEdge receiver label\n" ++
      "      | throw s!\"no edge labelled {label} from {route.receiver}\"\n" ++
      "    refs := refs.push ref\n" ++
      "  unless survivingRoute route.name receiver refs do\n" ++
      "    throw s!\"no surviving binding of {route.name} on {route.receiver} along {route.route}\"\n\n" ++
      "end CasCatalogue\n"
    return body
  IO.FS.writeFile "CasContract/Publication.lean" text
  logInfo m!"wrote CasContract/Publication.lean ({text.length} bytes)"
