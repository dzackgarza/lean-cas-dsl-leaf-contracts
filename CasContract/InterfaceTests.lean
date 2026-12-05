module

import CasContract.Interface
meta import CasContract.Interface
import LeanCategories.Catalogue.Semantics.Foundation.Cardinality
meta import LeanCategories.Catalogue.Semantics.Foundation.Cardinality
import LeanCategories.Catalogue.Semantics.Foundation.Objects
meta import LeanCategories.Catalogue.Semantics.Foundation.Objects

open Lean CasCatalogue


run_cmd do
  let state ← Lean.Elab.Command.liftTermElabM semanticState
  let some card := state.functor? FunctorId.setsCardinality
    | throwError "missing actual cardinality functor"
  let some fin := state.objects.find? (·.id.raw == "obj.sets.fin")
    | throwError "missing actual finite object family"
  let some integers := state.objects.find? (·.id.raw == "obj.sets.integers")
    | throwError "missing actual integer object family"
  let ports : Array (InterfacePort (Name × Name)) := #[
    ⟨card.source, 0, card.id.raw, fin.id.raw, (card.declaration, fin.declaration)⟩,
    ⟨card.source, 2, card.id.raw, integers.id.raw, (card.declaration, integers.declaration)⟩]
  let registration : Registration :=
    { category := card.source, version := 0, operation := card.id.raw,
      input := fin.id.raw, backend := "one", preferredRoutes := #[] }
  let validateRoute : InterfacePort (Name × Name) → PreferredRoute → Except String Unit :=
    fun _ _ => .error "no preferred route supplied by this test"
  let manifest : Manifest := {
    backends := #[⟨"one", "first", #[]⟩, ⟨"two", "second", #[]⟩]
    registrations := #[registration, { registration with backend := "two" }] }
  let .ok admitted := Manifest.admit manifest ports validateRoute
    | throwError "valid competing registrations were not both admitted"
  unless admitted.size == 2 && admitted.all (fun pair =>
    pair.2.payload == (card.declaration, fin.declaration)) do
    throwError "admission lost the selected payload or ranked backends"
  let rejectedRow (result : Except String (Array (Registration × InterfacePort (Name × Name))))
      (row : Nat) (label : String) : Lean.Elab.Command.CommandElabM Unit := do
    let .error reason := result
      | throwError "admission accepted the manifest whose {label} registration is invalid"
    unless reason.startsWith s!"registrations[{row}]: " do
      throwError "admission did not attribute the {label} failure to registration {row}: {reason}"
  let .ok #[first] := Manifest.admit { manifest with registrations := #[registration] }
      ports validateRoute
    | throwError "the valid first registration did not admit independently"
  unless first.1.backend == "one" &&
      first.2.payload == (card.declaration, fin.declaration) do
    throwError "independent admission changed the registration or its payload"
  let .ok reversed := Manifest.admit
      { manifest with registrations := manifest.registrations.reverse } ports validateRoute
    | throwError "admission depended on the order of the registrations"
  unless reversed.map (·.1.backend) == #["two", "one"] do
    throwError "admission ranked the backends"
  let badRows : Array (String × Registration) := #[
    ("category", { registration with category := .atom ⟨"cat.sets"⟩ }),
    ("version", { registration with version := 1 }),
    ("input", { registration with input := integers.id.raw }),
    ("operation", { registration with operation := "meth.cardinality" }),
    ("route", { registration with preferredRoutes :=
      #[⟨"cardinality", "cat.sets", #["invalid"]⟩] })]
  for (label, bad) in badRows do
    rejectedRow (Manifest.admit { manifest with registrations := #[registration, bad] }
      ports validateRoute) 1 label
  rejectedRow (Manifest.admit { manifest with registrations :=
    #[registration, { registration with version := 1 }, { registration with backend := "two" }] }
    ports validateRoute) 1 "middle"
  unless !(Manifest.admit manifest (ports ++ ports) validateRoute).isOk do
    throwError "duplicate published port was accepted"
  let backendJson (name command : String) : Json :=
    Json.mkObj [("name", toJson name), ("command", toJson command), ("args", .arr #[])]
  let rowJson (category : Json) (backend : String) : Json :=
    Json.mkObj [("operation", toJson card.id.raw), ("input", toJson fin.id.raw),
      ("backend", toJson backend), ("preferredRoutes", .arr #[]),
      ("category", category), ("version", toJson (0 : Nat))]
  let leavesJson (registrations : Array Json) : String :=
    (Json.mkObj [("backends", .arr #[backendJson "one" "first", backendJson "two" "second"]),
      ("registrations", .arr registrations)]).compress
  let published := CategoryIdentity.encode card.source
  let .ok decoded := (Json.parse (leavesJson
      #[rowJson published "one", rowJson published "two"]) >>= Manifest.parse)
    | throwError "the public manifest decoder rejected the two-provider manifest"
  unless decoded.backends.size == 2 && decoded.registrations.size == 2 do
    throwError "the public manifest decoder lost a backend or a registration"
  let .ok decodedAdmitted := Manifest.admit decoded ports validateRoute
    | throwError "typed admission rejected the decoded two-provider manifest"
  unless decodedAdmitted.size == 2 do
    throwError "the decoded two-provider manifest lost a registration"
  let .ok misdeclared := (Json.parse (leavesJson #[rowJson published "one",
      rowJson (.mkObj [("kind", toJson "atom"), ("id", toJson "cat.sets")]) "two"])
      >>= Manifest.parse)
    | throwError "the decoder rejected a schema-valid manifest before semantic admission"
  rejectedRow (Manifest.admit misdeclared ports validateRoute) 1 "misdeclared"
  let undeclared := (Json.parse (leavesJson #[rowJson published "one", rowJson published "ghost"])
      >>= Manifest.parse)
  match undeclared with
  | .ok _ => throwError "the decoder accepted a registration naming an undeclared backend"
  | .error reason =>
    unless reason.startsWith "registrations[1]: " do
      throwError "the decoder did not name the undeclared-backend registration: {reason}"
  rejectedRow (Manifest.admit { manifest with registrations := #[badRows[1]!.2, registration] }
    ports validateRoute) 0 "first"
  rejectedRow (Manifest.admit { manifest with registrations :=
    #[registration, { registration with backend := "two" }, badRows[1]!.2] }
    ports validateRoute) 2 "last"
  let misdeclaredRow : Json := .mkObj [("kind", toJson "atom"), ("id", toJson "cat.sets")]
  let .ok misdeclaredFirst := (Json.parse
      (leavesJson #[rowJson misdeclaredRow "one", rowJson published "two"]) >>= Manifest.parse)
    | throwError "the decoder rejected a schema-valid manifest before semantic admission"
  rejectedRow (Manifest.admit misdeclaredFirst ports validateRoute) 0 "first misdeclared"
  let describe (payload : Name × Name) : Json :=
    Json.mkObj [("declaration", toJson payload.1.toString),
      ("inputDeclaration", toJson payload.2.toString)]
  let .ok exported := InterfacePort.categoryInterfaces ports describe
    | throwError "valid interface did not export"
  let .ok #[category] := exported.getArr? | throwError "category grouping failed"
  let .ok expression := category.getObjVal? "expression" | throwError "missing category expression"
  let .ok decoded := CategoryIdentity.decode expression | throwError "category failed round trip"
  unless decoded.syntacticEq card.source do throwError "category changed"
  let .ok versions := category.getObjValAs? (Array Json) "versions"
    | throwError "missing versions"
  unless versions.size == 2 do throwError "distinct versions lost"
  for port in ports do
    let some version := versions.find? (fun row => row.getObjValAs? Nat "version" == .ok port.version)
      | throwError "missing selected version"
    let .ok #[entry] := version.getObjValAs? (Array Json) "ports"
      | throwError "export created additional operation/input pairs"
    let .ok signature := entry.getObjVal? "signature" | throwError "missing signature"
    unless entry.getObjValAs? String "operation" == .ok port.operation &&
      entry.getObjValAs? String "input" == .ok port.input &&
      signature == describe port.payload do
      throwError "export changed the actual admitted port"
