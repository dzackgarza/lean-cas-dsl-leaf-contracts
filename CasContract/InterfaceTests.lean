module

import CasContract.Interface
meta import CasContract.Interface
import CasContract.Supplier
meta import CasContract.Supplier
open Lean CasCatalogue


run_cmd do
  let state ← runtimeState
  let ports ← IO.ofExcept (publishedPorts state)
  let finPort := ports.find? (·.input == "obj.sets.fin")
  let some port := finPort
    | throwError "the published supplier carries no obj.sets.fin port"
  let registration : Registration :=
    { category := port.category, version := port.version, operation := port.operation,
      input := port.input, backend := "one", preferredRoutes := #[] }
  let validateRoute := publicationRoute state
  let manifest : Manifest := {
    backends := #[⟨"one", "first", #[]⟩, ⟨"two", "second", #[]⟩]
    registrations := #[registration, { registration with backend := "two" }] }
  let .ok admitted := Manifest.admit manifest ports validateRoute
    | throwError "valid competing registrations were not both admitted"
  unless admitted.size == 2 && admitted.all (fun pair =>
    pair.2.payload.input.id.raw == "obj.finite_sets.fin" && pair.1.version == 1 &&
      pair.2.payload.restriction.isSome && pair.2.payload.resultLiteral.isSome) do
    throwError "admission lost the selected payload or ranked backends"
  let rejectedRow (result : Except String
      (Array (Registration × InterfacePort PortPayload)))
      (row : Nat) (label : String) : Lean.Elab.Command.CommandElabM Unit := do
    let .error reason := result
      | throwError "admission accepted the manifest whose {label} registration is invalid"
    unless reason.startsWith s!"registrations[{row}]: " do
      throwError "admission did not attribute the {label} failure to registration {row}: {reason}"
  let .ok #[first] := Manifest.admit { manifest with registrations := #[registration] }
      ports validateRoute
    | throwError "the valid first registration did not admit independently"
  unless first.1.backend == "one" &&
      first.2.payload.functor.declaration.toString ==
        "CasCatalogue.Foundation.Cardinality.setsCardinality" &&
      first.2.payload.input.id.raw == "obj.finite_sets.fin" && first.1.version == 1 do
    throwError "independent admission changed the registration or its payload"
  let .ok reversed := Manifest.admit
      { manifest with registrations := manifest.registrations.reverse } ports validateRoute
    | throwError "admission depended on the order of the registrations"
  unless reversed.map (·.1.backend) == #["two", "one"] do
    throwError "admission ranked the backends"
  let badRows : Array (String × Registration) := #[
    ("category", { registration with
      category := .construct ⟨"ctor.core"⟩ #[.category (.atom ⟨"cat.sets"⟩)] }),
    ("version", { registration with version := 5 }),
    ("input", { registration with input := "obj.sets.integers" }),
    ("operation", { registration with operation := "fun.sets.cardinality" }),
    ("route", { registration with preferredRoutes :=
      #[⟨"cardinality", "cat.sets", #["invalid"]⟩] })]
  for (label, bad) in badRows do
    rejectedRow (Manifest.admit { manifest with registrations := #[registration, bad] }
      ports validateRoute) 1 label
  rejectedRow (Manifest.admit { manifest with registrations :=
    #[registration, { registration with version := 5 }, { registration with backend := "two" }] }
    ports validateRoute) 1 "middle"
  unless !(Manifest.admit manifest (ports ++ ports) validateRoute).isOk do
    throwError "duplicate published port was accepted"
  let backendJson (name command : String) : Json :=
    Json.mkObj [("name", toJson name), ("command", toJson command), ("args", .arr #[])]
  let rowJson (category : Json) (backend : String) : Json :=
    Json.mkObj [("operation", toJson port.operation), ("input", toJson port.input),
      ("backend", toJson backend), ("preferredRoutes", .arr #[]),
      ("category", category), ("version", toJson port.version)]
  let leavesJson (registrations : Array Json) : String :=
    (Json.mkObj [("backends", .arr #[backendJson "one" "first", backendJson "two" "second"]),
      ("registrations", .arr registrations)]).compress
  let published := CategoryIdentity.encode port.category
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
      rowJson (.mkObj [("kind", toJson "opaque"), ("id", toJson "cat.opaque")]) "two"])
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
  let misdeclaredRow : Json := .mkObj [("kind", toJson "construct"), ("id", toJson "ctor.core"),
    ("args", .arr #[Json.mkObj [("kind", toJson "category"),
      ("value", .mkObj [("kind", toJson "atom"), ("id", toJson "cat.opaque")])]])]
  let .ok misdeclaredFirst := (Json.parse
      (leavesJson #[rowJson misdeclaredRow "one", rowJson published "two"]) >>= Manifest.parse)
    | throwError "the decoder rejected a schema-valid manifest before semantic admission"
  rejectedRow (Manifest.admit misdeclaredFirst ports validateRoute) 0 "first misdeclared"
  let describe (payload : PortPayload) : Json :=
    Json.mkObj [("surface", toJson payload.method.name),
      ("method", toJson payload.method.id.raw),
      ("shape", toJson (match payload.method.shape with
        | .object => "object" | .isoInvariant => "isoInvariant")),
      ("callable", toJson payload.functor.declaration.toString),
      ("realization", toJson payload.functor.realization.toString),
      ("domain", toJson (CategoryIdentity.encode payload.functor.source).compress),
      ("result", toJson (CategoryIdentity.encode payload.functor.target).compress),
      ("inputForm", toJson payload.input.id.raw),
      ("inputCallable", toJson payload.input.declaration.toString),
      ("refinedBy", toJson (match payload.restriction with
        | some r => r.refinedBy | none => "")),
      ("refinementRoute", toJson (match payload.restriction with
        | some r => r.route.toList | none => ([] : List String))),
      ("identification", toJson (match payload.restriction with
        | some r => r.identification.toString | none => "")),
      ("resultLiteral", toJson (match payload.resultLiteral with
        | some name => name.toString | none => ""))]
  let .ok exported := InterfacePort.categoryInterfaces ports describe
    | throwError "valid interface did not export"
  let .ok #[category] := exported.getArr? | throwError "category grouping failed"
  let .ok expression := category.getObjVal? "expression" | throwError "missing category expression"
  let .ok decoded := CategoryIdentity.decode expression | throwError "category failed round trip"
  unless decoded.syntacticEq port.category do throwError "category changed"
  let .ok versions := category.getObjValAs? (Array Json) "versions"
    | throwError "missing versions"
  unless versions.size == 2 do throwError "distinct versions lost"
  for port in ports do
    let some version :=
        versions.find? (fun row => row.getObjValAs? Nat "version" == .ok port.version)
      | throwError "missing selected version"
    let .ok entries := version.getObjValAs? (Array Json) "ports"
      | throwError "export lost the version's ports"
    let some entry := entries.find? fun row =>
        row.getObjValAs? String "operation" == .ok port.operation &&
          row.getObjValAs? String "input" == .ok port.input
      | throwError "the exported version does not carry the published port"
    let .ok signature := entry.getObjVal? "signature" | throwError "missing signature"
    unless entry.getObjValAs? String "operation" == .ok port.operation &&
      entry.getObjValAs? String "input" == .ok port.input &&
      signature == describe port.payload do
      throwError "export changed the actual admitted port"
