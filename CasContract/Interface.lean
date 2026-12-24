module

public import CasContract.Registration

public section

open Lean

namespace CasCatalogue

/-- The version annotation on a resolved computational port. The payload is the
    kernel's checked callable, dependent input domain and result representation,
    not an additional mathematical declaration or information supplied by a leaf. -/
structure InterfacePort (Payload : Type) where
  category : CategoryExpr
  version : Nat
  operation : String
  input : String
  payload : Payload

namespace InterfacePort

variable {Payload : Type}

def accepts (port : InterfacePort Payload) (registration : Registration) : Bool :=
  port.category.syntacticEq registration.category &&
    port.version == registration.version &&
    port.operation == registration.operation && port.input == registration.input

def sameAddress (a b : InterfacePort Payload) : Bool :=
  a.category.syntacticEq b.category && a.version == b.version &&
    a.operation == b.operation && a.input == b.input

/-- The kernel supplies the already resolved typed ports. Multiple rows for one
    address are a publication error, not a choice of implementation. -/
def validate (ports : Array (InterfacePort Payload)) : Except String Unit := do
  for (port, i) in ports.zipIdx do
    if (ports.extract 0 i).any (port.sameAddress ·) then
      throw s!"duplicate interface port {port.operation}/{port.input} at version {port.version}"

/-- Resolve the complete address, retaining the actual checked payload. -/
def resolve (ports : Array (InterfacePort Payload)) (registration : Registration) :
    Except String (InterfacePort Payload) := do
  match ports.filter (·.accepts registration) with
  | #[port] => return port
  | #[] => throw <| s!"no published port {registration.operation}/{registration.input} " ++
      s!"at category {repr registration.category}, version {registration.version}"
  | _ => throw s!"ambiguous published interface for {registration.operation}/{registration.input}"

/-- Export precisely the same checked port data used for admission. The
    description function projects the dependent signature and codec layout
    from the actual payload; it must not infer them from address strings. -/
def categoryInterfaces (ports : Array (InterfacePort Payload))
    (describe : Payload → Json) : Except String Json := do
  validate ports
  let mut categories : Array CategoryExpr := #[]
  for port in ports do
    unless categories.any (·.syntacticEq port.category) do
      categories := categories.push port.category
  return .arr <| categories.map fun category => Id.run do
    let members := ports.filter (·.category.syntacticEq category)
    let mut versions : Array Nat := #[]
    for port in members do
      unless versions.contains port.version do
        versions := versions.push port.version
    return Json.mkObj [
      ("expression", CategoryIdentity.encode category),
      ("versions", .arr <| versions.map fun version =>
        Json.mkObj [("version", toJson version),
          ("ports", .arr <| (members.filter (·.version == version)).map fun port =>
            Json.mkObj [("operation", toJson port.operation), ("input", toJson port.input),
              ("signature", describe port.payload)])])]

def publication (ports : Array (InterfacePort Payload)) (describe : Payload → Json) :
    Except String Json := do
  return Json.mkObj [("categoryInterfaceVersion", toJson (1 : Nat)),
    ("categoryInterfaces", ← categoryInterfaces ports describe)]

end InterfacePort

namespace Manifest

variable {Payload : Type}

/-- Atomically admit parsed registrations against the kernel's resolved port
    data. The existing mathematical route resolver validates each preferred
    route in that port's actual context. Backend order does not enter either
    lookup. No admitted registration escapes on a later failure. -/
def admit (manifest : Manifest) (ports : Array (InterfacePort Payload))
    (checkRoute : InterfacePort Payload → PreferredRoute → Except String Unit) :
    Except String (Array (Registration × InterfacePort Payload)) := do
  InterfacePort.validate ports
  manifest.registrations.zipIdx.mapM fun (registration, i) => do
    let port ← (InterfacePort.resolve ports registration).mapError
      (fun reason => s!"registrations[{i}]: {reason}")
    for route in registration.preferredRoutes do
      (checkRoute port route).mapError (fun reason => s!"registrations[{i}]: {reason}")
    return (registration, port)

end Manifest

end CasCatalogue
