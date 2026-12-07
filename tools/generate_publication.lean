module
import CasContract.Interface
meta import CasContract.Interface
import LeanCategories.Catalogue.Semantics.Foundation.Cardinality
meta import LeanCategories.Catalogue.Semantics.Foundation.Cardinality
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

end PublicationSource

run_cmd do
  let text ← liftTermElabM do
    let state ← semanticState
    let some card := state.functor? FunctorId.setsCardinality
      | throwError "the catalogue has no registered sets-cardinality functor"
    let some fin := state.objects.find? (·.id.raw == "obj.sets.fin")
      | throwError "the catalogue has no registered obj.sets.fin form"
    let some integers := state.objects.find? (·.id.raw == "obj.sets.integers")
      | throwError "the catalogue has no registered obj.sets.integers form"
    let port (form : ObjectEntry) (version : Nat) : String :=
      s!"  ⟨{PublicationSource.expression card.source}, {version}, {repr card.id.raw}, " ++
        s!"{repr form.id.raw}, ({repr card.declaration.toString}.toName, " ++
        s!"{repr form.declaration.toString}.toName)⟩"
    let ports : Array String := #[port fin 0, port integers 2]
    let mut bindings : Array String := #[]
    for row in state.functors do
      if let .construct ctor args := row.source then
        for argument in args do
          if let .category receiver := argument then
            if let some receiverId := (CategoryIdentity.encode receiver).getObjValAs? String "id" |>.toOption then
              bindings := bindings.push
                s!"  ({repr row.id.raw}, {repr receiverId}, #[{repr ctor.raw}])"
    let body :=
      "module\n\n" ++
      "public import CasContract.Interface\n\n" ++
      "public section\n\nopen Lean\n\nnamespace CasCatalogue\n\n" ++
      "def publishedPorts : Array (InterfacePort (Name × Name)) := #[\n" ++
      ",\n".intercalate ports.toList ++
      "]\n\n" ++
      "def survivingBindings : Array (String × String × Array String) := #[\n" ++
      ",\n".intercalate bindings.toList ++
      "]\n\n" ++
      "def publicationRoute (port : InterfacePort (Name × Name))\n" ++
      "    (route : PreferredRoute) : Except String Unit := do\n" ++
      "  let .construct _ args := port.category\n" ++
      "    | throw s!\"port {port.operation} has no constructor context for {route.name}\"\n" ++
      "  let receivers := args.filterMap fun argument =>\n" ++
      "    match argument with\n" ++
      "    | .category value => (CategoryIdentity.encode value).getObjValAs? String \"id\" |>.toOption\n" ++
      "    | _ => none\n" ++
      "  unless receivers.contains route.receiver do\n" ++
      "    throw s!\"no receiver {route.receiver} in the published interface of {port.operation}\"\n" ++
      "  unless survivingBindings.any (fun (name, receiver, edges) =>\n" ++
      "      name == route.name && receiver == route.receiver && edges == route.route) do\n" ++
      "    throw s!\"no surviving binding of {route.name} on {route.receiver} along {route.route}\"\n\n" ++
      "end CasCatalogue\n"
    return body
  IO.FS.writeFile "CasContract/Publication.lean" text
  logInfo m!"wrote CasContract/Publication.lean ({text.length} bytes)"
