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
    let categoryId (e : CategoryExpr) : String :=
      match (CategoryIdentity.encode e).getObjValAs? String "id" with
      | .ok id => id | .error _ => ""
    let port (form : ObjectEntry) (version : Nat) (note : String) : String :=
      "  ⟨" ++ PublicationSource.expression method.owner ++ ", " ++ toString version ++ ", " ++
        PublicationSource.q method.name ++ ", " ++ PublicationSource.q form.id.raw ++ ", " ++
        "{ surface := " ++ PublicationSource.q method.name ++ ", " ++
        "methodId := " ++ PublicationSource.q method.id.raw ++ ", " ++
        "shape := " ++ PublicationSource.q shapeName ++ ", " ++
        "callable := " ++ PublicationSource.q functor.declaration.toString ++ ".toName, " ++
        "realization := " ++ PublicationSource.q functor.realization.toString ++ ".toName, " ++
        "domain := " ++ PublicationSource.q (categoryId functor.source) ++ ", " ++
        "result := " ++ PublicationSource.q (categoryId functor.target) ++ ", " ++
        "inputForm := " ++ PublicationSource.q form.id.raw ++ ", " ++
        "inputCallable := " ++ PublicationSource.q form.declaration.toString ++ ".toName, " ++
        "sourceNote := " ++ PublicationSource.q note ++ " }⟩"
    let ports : Array String := #[
      port fin 1 "specs/001-sets/spec.md:120-144 version 1 finite universal objects",
      port integers 2 "specs/001-sets/spec.md:120-144 version 2 named countable carriers"]
    let mut edges : Array String := #[]
    for row in state.categories do
      for edge in state.edgesFrom row.expression do
        edges := edges.push <| "  (" ++ PublicationSource.q (categoryId edge.source) ++ ", " ++
          PublicationSource.q (PublicationSource.label edge.ref) ++ ", " ++
          PublicationSource.q (categoryId edge.target) ++ ")"
    let mut bindings : Array String := #[]
    for operation in state.operations do
      bindings := bindings.push <| "  (" ++ PublicationSource.q operation.category.raw ++ ", " ++
        PublicationSource.q operation.name ++ ")"
    let body :=
      "module\n\npublic import CasContract.Interface\n\npublic section\n\nopen Lean\n\n" ++
      "namespace CasCatalogue\n\n" ++
      "structure PortPayload where\n  surface : String\n  methodId : String\n  shape : String\n" ++
      "  callable : Name\n  realization : Name\n  domain : String\n  result : String\n" ++
      "  inputForm : String\n  inputCallable : Name\n  sourceNote : String\n" ++
      "  deriving Repr, DecidableEq\n\n" ++
      "def publishedPorts : Array (InterfacePort PortPayload) := #[\n" ++
      ",\n".intercalate ports.toList ++ "]\n\n" ++
      "def structuralEdges : Array (String × String × String) := #[\n" ++
      ",\n".intercalate edges.toList ++ "]\n\n" ++
      "def operationBindings : Array (String × String) := #[\n" ++
      ",\n".intercalate bindings.toList ++ "]\n\n" ++
      "def binds (category name : String) : Bool :=\n" ++
      "  operationBindings.any fun entry => entry.1 == category && entry.2 == name\n\n" ++
      "def walk : String → List String → Option (List String × String)\n" ++
      "  | current, [] => some ([], current)\n" ++
      "  | current, label :: rest =>\n" ++
      "    match structuralEdges.find? (fun edge => edge.1 == current && edge.2.1 == label) with\n" ++
      "    | none => none\n" ++
      "    | some edge =>\n" ++
      "      match walk edge.2.2 rest with\n" ++
      "      | none => none\n" ++
      "      | some (sources, target) => some (current :: sources, target)\n\n" ++
      "def survives (receiver : String) (labels : Array String) (name : String) : Bool :=\n" ++
      "  match walk receiver labels.toList with\n" ++
      "  | none => false\n" ++
      "  | some (sources, target) =>\n" ++
      "    binds target name && !sources.any fun category => binds category name\n\n" ++
      "def publicationRoute (_port : InterfacePort PortPayload)\n" ++
      "    (route : PreferredRoute) : Except String Unit := do\n" ++
      "  unless survives route.receiver route.route route.name do\n" ++
      "    throw s!\"no surviving binding of {route.name} on {route.receiver} along {route.route}\"\n\n" ++
      "end CasCatalogue\n"
    return body
  IO.FS.writeFile "CasContract/Publication.lean" text
  logInfo m!"wrote CasContract/Publication.lean ({text.length} bytes)"
