module

public import CasContract.Registration
public meta import CasContract.Registration
public meta import CasContract.CategoryIdentity

@[expose] public section

open Lean CasCatalogue

namespace CasContract.RegistrationTests

def parseJson (value : String) : IO Json :=
  IO.ofExcept (Json.parse value)

def require (condition : Bool) (message : String) : IO Unit := do
  unless condition do throw (IO.userError message)

def expressions : Array CategoryExpr := #[
  .atom ⟨"cat.sets"⟩,
  .opaque ⟨"cat.opaque"⟩,
  .familyTotal ⟨"fam.modules"⟩,
  .classifierTotal ⟨"clf.sets.enumerated"⟩,
  .refine (.atom ⟨"cat.sets"⟩) ⟨"clf.sets.enumerated"⟩,
  .construct ⟨"ctor.core"⟩ #[.category (.atom ⟨"cat.sets"⟩)],
  .construct ⟨"ctor.slice"⟩ #[.category (.atom ⟨"cat.sets"⟩), .object ⟨"X"⟩],
  .construct ⟨"ctor.elements"⟩ #[.functor ⟨"fun.test"⟩],
  .familyApp ⟨"fam.modules"⟩ #[.variable ⟨"R"⟩],
  .familyApp ⟨"fam.modules"⟩ #[.apply ⟨"p"⟩ (.variable ⟨"R"⟩)],
  .familyApp ⟨"fam.modules"⟩ #[.apply2 ⟨"p"⟩ (.variable ⟨"R"⟩) (.variable ⟨"S"⟩)],
  .familyApp ⟨"fam.modules"⟩ #[.apply3 ⟨"p"⟩ (.variable ⟨"R"⟩) (.variable ⟨"S"⟩) (.variable ⟨"T"⟩)]]

run_cmd do
  show IO Unit from do
      for a in expressions do
        let wire := CategoryIdentity.encode a
        let b ← IO.ofExcept (CategoryIdentity.decode wire)
        require (a.syntacticEq b) s!"category round trip failed: {wire.compress}"
        require (CategoryIdentity.encode b == wire)
          "encoding did not preserve the structural identity"
      for a in expressions do
        for b in expressions do
          require ((CategoryIdentity.encode a == CategoryIdentity.encode b) == a.syntacticEq b)
            "wire identity disagreed with CategoryExpr.syntacticEq"
      let input ← parseJson <|
        "{\"backends\":[{\"name\":\"peer\",\"command\":\"python3\",\"args\":[]}]," ++
        "\"registrations\":[{\"operation\":\"meth.cardinality\",\"input\":\"obj.sets.fin\"," ++
        "\"backend\":\"peer\",\"preferredRoutes\":[]," ++
        "\"category\":{\"kind\":\"atom\",\"id\":\"cat.sets\"},\"version\":0}]}"
      let manifest ← IO.ofExcept (Manifest.parse input)
      let registration := manifest.registrations[0]!
      require (registration.category.syntacticEq expressions[0]!) "decoded category was not Sets"
      require (registration.version == 0) "decoded version was not zero"
      let badCategories := #[
        "\"cat.sets\"",
        "{\"kind\":\"atom\",\"id\":\"\"}",
        "{\"kind\":\"atom\",\"id\":\"cat.sets\",\"args\":[]}",
        "{\"kind\":\"familyApp\",\"id\":\"fam.modules\"," ++
          "\"args\":[{\"kind\":\"apply2\",\"id\":\"p\",\"args\":[]}]}"]
      for bad in badCategories do
        require (!(CategoryIdentity.decode (← parseJson bad)).isOk)
          s!"accepted malformed category {bad}"
      let rows ← IO.ofExcept (Manifest.arrayField input "registrations")
      let fields ← IO.ofExcept rows[0]!.getObj?
      let root ← IO.ofExcept input.getObj?
      for (key, replacement) in #[
          ("version", some (toJson (-1 : Int))),
          ("version", some (toJson "0")),
          ("version", none),
          ("category", some (toJson "cat.sets")),
          ("category", none)] do
        let changed := Json.mkObj ((fields.toList.filter (·.1 != key)) ++
          (replacement.toList.map fun v => (key, v)))
        let bad := Json.mkObj ((root.toList.filter (·.1 != "registrations")) ++
          [("registrations", .arr #[rows[0]!, changed])])
        let .error reason := Manifest.parse bad
          | throw (IO.userError s!"accepted malformed second registration: {bad.compress}")
        require (reason.startsWith "registrations[1]: ")
          s!"the decoder did not name the malformed second registration: {reason}"
      let rejection (bad : Json) : IO String := do
        let .error reason := Manifest.parse bad
          | throw (IO.userError s!"accepted malformed manifest: {bad.compress}")
        return reason
      let rootWithout (key : String) : List (String × Json) := root.toList.filter (·.1 != key)
      let rowWithout (key : String) : List (String × Json) := fields.toList.filter (·.1 != key)
      let withRow (row : Json) : Json := Json.mkObj (rootWithout "registrations" ++
        [("registrations", .arr #[rows[0]!, row])])
      let unexpectedRoot ← rejection (Json.mkObj (root.toList ++ [("priority", toJson (1 : Nat))]))
      require (unexpectedRoot.endsWith "`priority`")
        s!"the decoder did not name the unknown root field: {unexpectedRoot}"
      let missingRoot ← rejection (Json.mkObj (rootWithout "registrations"))
      require (missingRoot.endsWith "`registrations`")
        s!"the decoder did not name the missing root field: {missingRoot}"
      let unexpectedRow ← rejection (withRow (Json.mkObj (fields.toList ++
        [("priority", toJson (1 : Nat))])))
      require (unexpectedRow.startsWith "registrations[1]: " && unexpectedRow.endsWith "`priority`")
        s!"the decoder did not name the unknown field of the second registration: {unexpectedRow}"
      let missingRow ← rejection (withRow (Json.mkObj (rowWithout "preferredRoutes")))
      require (missingRow.startsWith "registrations[1]: " &&
        missingRow.endsWith "`preferredRoutes`")
        s!"the decoder did not name the missing field of the second registration: {missingRow}"
      let emptyRouteJson : Json := Json.mkObj [("name", toJson "cardinality"),
        ("receiver", toJson "cat.sets"), ("route", .arr #[])]
      let emptyRoute ← rejection (withRow (Json.mkObj (rowWithout "preferredRoutes" ++
        [("preferredRoutes", .arr #[emptyRouteJson])])))
      require (emptyRoute.startsWith "registrations[1]: preferredRoutes[0]: " &&
        emptyRoute.endsWith "the field `route` must be nonempty")
        s!"the decoder did not reject the empty route of the second registration: {emptyRoute}"
      let backendJson (name command : String) : Json :=
        Json.mkObj [("name", toJson name), ("command", toJson command), ("args", .arr #[])]
      let duplicated ← parseJson (Json.mkObj [("backends", .arr #[backendJson "peer" "python3",
        backendJson "peer" "second"]), ("registrations", .arr #[])]).compress
      let .error duplicateReason := Manifest.parse duplicated
        | throw (IO.userError "accepted a duplicate backend name")
      require (duplicateReason.startsWith "backends[1]: ")
        s!"the decoder did not name the duplicate backend: {duplicateReason}"
      let threeBackends : Array Json := #[backendJson "peer" "python3",
        backendJson "second" "second", backendJson "peer" "third"]
      let repeated ← parseJson (Json.mkObj [("backends", .arr threeBackends),
        ("registrations", .arr #[])]).compress
      let .error repeatedReason := Manifest.parse repeated
        | throw (IO.userError "accepted a duplicate backend name")
      require (repeatedReason.startsWith "backends[2]: ")
        s!"the decoder did not name the third backend: {repeatedReason}"
      let badCategoryRow := Json.mkObj (rowWithout "category" ++ [("category", toJson "cat.sets")])
      let firstBad ← rejection (Json.mkObj (rootWithout "registrations" ++
        [("registrations", .arr #[badCategoryRow, rows[0]!])]))
      require (firstBad.startsWith "registrations[0]: ")
        s!"the decoder did not name the first registration: {firstBad}"

end CasContract.RegistrationTests
