module

public import Lean.Data.Json
public import LeanCategories.Catalogue.Syntax

public section

open Lean

namespace CasCatalogue.CategoryIdentity

private def node (kind id : String) (fields : List (String × Json) := []) : Json :=
  Json.mkObj ([("kind", toJson kind), ("id", toJson id)] ++ fields)

private def fields (json : Json) (expected : Array String) : Except String Unit := do
  let obj ← json.getObj?
  for (name, _) in obj.toList do
    unless expected.contains name do throw s!"unexpected category field `{name}`"
  for name in expected do
    unless (json.getObjVal? name).isOk do throw s!"missing category field `{name}`"

private def identifier (json : Json) : Except String String := do
  let id ← json.getObjValAs? String "id"
  if id.isEmpty then throw "empty category identifier"
  return id

partial def encodeParameter : ParameterExpr → Json
  | .variable id => node "variable" id.raw
  | .apply op a => node "apply" op.raw [("args", .arr #[encodeParameter a])]
  | .apply2 op a b =>
      node "apply2" op.raw [("args", .arr #[encodeParameter a, encodeParameter b])]
  | .apply3 op a b c =>
      node "apply3" op.raw
        [("args", .arr #[encodeParameter a, encodeParameter b, encodeParameter c])]

partial def decodeParameter (json : Json) : Except String ParameterExpr := do
  let kind ← json.getObjValAs? String "kind"
  let id ← identifier json
  match kind with
  | "variable" =>
    fields json #["kind", "id"]
    return .variable ⟨id⟩
  | "apply" | "apply2" | "apply3" =>
    fields json #["kind", "id", "args"]
    let args ← (← json.getObjVal? "args").getArr?
    match kind, args with
    | "apply", #[a] => return .apply ⟨id⟩ (← decodeParameter a)
    | "apply2", #[a, b] => return .apply2 ⟨id⟩ (← decodeParameter a) (← decodeParameter b)
    | "apply3", #[a, b, c] =>
      return .apply3 ⟨id⟩ (← decodeParameter a) (← decodeParameter b) (← decodeParameter c)
    | _, _ => throw s!"wrong arity for parameter expression `{kind}`"
  | _ => throw s!"unknown parameter expression `{kind}`"

mutual

partial def encode : CategoryExpr → Json
  | .atom id => node "atom" id.raw
  | .opaque id => node "opaque" id.raw
  | .familyTotal id => node "familyTotal" id.raw
  | .classifierTotal id => node "classifierTotal" id.raw
  | .familyApp id args => node "familyApp" id.raw [("args", .arr (args.map encodeParameter))]
  | .construct id args => node "construct" id.raw [("args", .arr (args.map encodeArg))]
  | .refine base id => node "refine" id.raw [("base", encode base)]

partial def encodeArg : ConstructorArg → Json
  | .category value => Json.mkObj [("kind", toJson "category"), ("value", encode value)]
  | .object id => node "object" id.raw
  | .functor id => node "functor" id.raw

end

mutual

partial def decode (json : Json) : Except String CategoryExpr := do
  let kind ← json.getObjValAs? String "kind"
  let id ← identifier json
  match kind with
  | "atom" | "opaque" | "familyTotal" | "classifierTotal" =>
    fields json #["kind", "id"]
    match kind with
    | "atom" => return .atom ⟨id⟩
    | "opaque" => return .opaque ⟨id⟩
    | "familyTotal" => return .familyTotal ⟨id⟩
    | _ => return .classifierTotal ⟨id⟩
  | "familyApp" =>
    fields json #["kind", "id", "args"]
    let args ← (← json.getObjVal? "args").getArr?
    return .familyApp ⟨id⟩ (← args.mapM decodeParameter)
  | "construct" =>
    fields json #["kind", "id", "args"]
    let args ← (← json.getObjVal? "args").getArr?
    return .construct ⟨id⟩ (← args.mapM decodeArg)
  | "refine" =>
    fields json #["kind", "base", "id"]
    return .refine (← decode (← json.getObjVal? "base")) ⟨id⟩
  | _ => throw s!"unknown category expression `{kind}`"

partial def decodeArg (json : Json) : Except String ConstructorArg := do
  let kind ← json.getObjValAs? String "kind"
  match kind with
  | "category" =>
    fields json #["kind", "value"]
    return .category (← decode (← json.getObjVal? "value"))
  | "object" | "functor" =>
    fields json #["kind", "id"]
    let id ← identifier json
    if kind == "object" then return .object ⟨id⟩ else return .functor ⟨id⟩
  | _ => throw s!"unknown constructor argument `{kind}`"

end

end CasCatalogue.CategoryIdentity
