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
  for bad in #[{ registration with category := .atom ⟨"cat.sets"⟩ },
      { registration with version := 1 },
      { registration with input := integers.id.raw },
      { registration with operation := "meth.cardinality" },
      { registration with preferredRoutes := #[⟨"cardinality", "cat.sets", #["invalid"]⟩] }] do
    unless !(Manifest.admit { manifest with registrations := #[registration, bad] }
        ports validateRoute).isOk do
      throwError "an invalid second registration was admitted"
  unless !(Manifest.admit manifest (ports ++ ports) validateRoute).isOk do
    throwError "duplicate published port was accepted"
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
