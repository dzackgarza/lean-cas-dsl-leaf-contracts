module

import CasContract.Registration
meta import CasContract.Registration
meta import CasContract.CategoryIdentity

open Lean CasCatalogue

private def parseJson (value : String) : IO Json :=
  IO.ofExcept (Json.parse value)

private def require (condition : Bool) (message : String) : IO Unit := do
  unless condition do throw (IO.userError message)

private def expressions : Array CategoryExpr := #[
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

#eval show IO Unit from do
  for a in expressions do
    let wire := CategoryIdentity.encode a
    let b ← IO.ofExcept (CategoryIdentity.decode wire)
    require (a.syntacticEq b) s!"category round trip failed: {wire.compress}"
    require (CategoryIdentity.encode b == wire) "encoding did not preserve the structural identity"
  for a in expressions do
    for b in expressions do
      require ((CategoryIdentity.encode a == CategoryIdentity.encode b) == a.syntacticEq b)
        "wire identity disagreed with CategoryExpr.syntacticEq"
  let input ← parseJson "{\"backends\":[{\"name\":\"peer\",\"command\":\"python3\",\"args\":[]}],\"registrations\":[{\"operation\":\"meth.cardinality\",\"input\":\"obj.sets.fin\",\"backend\":\"peer\",\"preferredRoutes\":[],\"category\":{\"kind\":\"atom\",\"id\":\"cat.sets\"},\"version\":0}]}"
  let manifest ← IO.ofExcept (Manifest.parse input)
  let registration := manifest.registrations[0]!
  require (registration.category.syntacticEq expressions[0]!) "decoded category was not Sets"
  require (registration.version == 0) "decoded version was not zero"
  let badCategories := #[
    "\"cat.sets\"",
    "{\"kind\":\"atom\",\"id\":\"\"}",
    "{\"kind\":\"atom\",\"id\":\"cat.sets\",\"args\":[]}",
    "{\"kind\":\"familyApp\",\"id\":\"fam.modules\",\"args\":[{\"kind\":\"apply2\",\"id\":\"p\",\"args\":[]}]}"]
  for bad in badCategories do
    require (!(CategoryIdentity.decode (← parseJson bad)).isOk) s!"accepted malformed category {bad}"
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
    require (!(Manifest.parse bad).isOk) s!"accepted malformed second registration: {bad.compress}"
