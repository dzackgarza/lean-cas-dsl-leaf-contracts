module

public import Lean.Data.Json
public import CasContract.CategoryIdentity

@[expose] public section

open Lean

namespace CasCatalogue

structure BackendProgram where
  name : String
  command : String
  args : Array String := #[]
  deriving Repr, Inhabited, DecidableEq

structure PreferredRoute where
  name : String
  receiver : String
  route : Array String
  deriving Repr, Inhabited, DecidableEq

structure Registration where
  operation : String
  input : String
  backend : String
  preferredRoutes : Array PreferredRoute
  category : CategoryExpr
  version : Nat
  deriving Repr, Inhabited

instance : BEq Registration where
  beq a b :=
    a.operation == b.operation && a.input == b.input && a.backend == b.backend &&
    a.preferredRoutes == b.preferredRoutes && a.category.syntacticEq b.category &&
    a.version == b.version

structure Manifest where
  backends : Array BackendProgram := #[]
  registrations : Array Registration := #[]
  deriving Repr, Inhabited

def manifestFile : String := "leaves.json"

namespace Manifest

def checkFields (names : Array String) (json : Json) : Except String Unit := do
  let fields ← json.getObj?
  for (name, _) in fields.toList do
    unless names.contains name do
      throw s!"an object has an unexpected field `{name}`"
  for name in names do
    unless (json.getObjVal? name).isOk do
      throw s!"an object is missing field `{name}`"

def stringField (j : Json) (k : String) : Except String String :=
  match j.getObjVal? k with
  | .ok v => v.getStr?.mapError fun _ => s!"the field `{k}` is not a string in {j.compress}"
  | .error _ => .error s!"the field `{k}` is missing in {j.compress}"

def backendOf (j : Json) : Except String BackendProgram := do
  checkFields #["name", "command", "args"] j
  let name ← stringField j "name"
  let command ← stringField j "command"
  let args ← match j.getObjVal? "args" with
    | .error _ => throw s!"the field `args` of {name} is missing"
    | .ok a => do
        let items ← a.getArr?.mapError fun _ => s!"the field `args` of {name} is not an array"
        items.mapM fun s => s.getStr?.mapError fun _ => s!"an argument of {name} is not a string"
  return { name, command, args }

def arrayField (j : Json) (k : String) : Except String (Array Json) :=
  match j.getObjVal? k with
  | .error _ => .error s!"the field `{k}` is missing"
  | .ok a => a.getArr?.mapError fun _ => s!"the field `{k}` is not an array"

def preferredRouteOf (j : Json) : Except String PreferredRoute := do
  checkFields #["name", "receiver", "route"] j
  let route ← match j.getObjVal? "route" with
    | .error _ => throw s!"the field `route` is missing in {j.compress}"
    | .ok a => do
        let items ← a.getArr?.mapError fun _ =>
          s!"the field `route` is not an array in {j.compress}"
        items.mapM fun s => s.getStr?.mapError fun _ =>
          s!"a route edge is not a string in {j.compress}"
  if route.isEmpty then throw "the field `route` must be nonempty"
  return { name := ← stringField j "name", receiver := ← stringField j "receiver", route }

def registrationOf (j : Json) : Except String Registration := do
  checkFields #["operation", "input", "backend", "preferredRoutes", "category", "version"] j
  return { operation := ← stringField j "operation", input := ← stringField j "input"
           backend := ← stringField j "backend"
           category := ← (CategoryIdentity.decode (← j.getObjVal? "category")).mapError
             (fun reason => s!"category: {reason}")
           version := ← (← j.getObjVal? "version").getNat? |>.mapError
             (fun reason => s!"version: {reason}")
           preferredRoutes := ← (← arrayField j "preferredRoutes").zipIdx.mapM fun (entry, index) =>
             (preferredRouteOf entry).mapError fun reason =>
               s!"preferredRoutes[{index}]: {reason}" }

def parse (j : Json) : Except String Manifest := do
  checkFields #["backends", "registrations"] j
  let backends ← (← arrayField j "backends").zipIdx.mapM fun (entry, index) =>
    (backendOf entry).mapError fun reason => s!"backends[{index}]: {reason}"
  let mut names : Array String := #[]
  for (backend, index) in backends.zipIdx do
    if names.contains backend.name then
      throw s!"backends[{index}]: duplicate backend name `{backend.name}`"
    names := names.push backend.name
  let registrations ← (← arrayField j "registrations").zipIdx.mapM fun (entry, index) => do
    let registration ← (registrationOf entry).mapError fun reason =>
      s!"registrations[{index}]: {reason}"
    unless names.contains registration.backend do
      throw s!"registrations[{index}]: backend `{registration.backend}` is not declared"
    pure registration
  return { backends, registrations }

def read (path : System.FilePath) : IO (Except String Manifest) := do
  let text ← IO.FS.readFile path
  return Json.parse text >>= parse

end Manifest

end CasCatalogue
