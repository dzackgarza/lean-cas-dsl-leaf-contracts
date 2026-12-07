module

public import CasContract.Interface

public section

open Lean

namespace CasCatalogue

def publishedPorts : Array (InterfacePort (Name × Name)) := #[
  ⟨(.construct ⟨"ctor.core"⟩ #[(.category (.atom ⟨"cat.sets"⟩))]), 0, "fun.sets.cardinality", "obj.sets.fin", ("CasCatalogue.Foundation.Cardinality.setsCardinality".toName, "CasCatalogue.Foundation.Objects.fin".toName)⟩,
  ⟨(.construct ⟨"ctor.core"⟩ #[(.category (.atom ⟨"cat.sets"⟩))]), 2, "fun.sets.cardinality", "obj.sets.integers", ("CasCatalogue.Foundation.Cardinality.setsCardinality".toName, "CasCatalogue.Foundation.Objects.integers".toName)⟩]

def survivingBindings : Array (String × String × Array String) := #[
  ("fun.slice_sets.forget", "cat.sets", #["ctor.slice"]),
  ("fun.module_points.projection", "fam.modules", #["ctor.elements"]),
  ("fun.sets.cardinality", "cat.sets", #["ctor.core"])]

def publicationRoute (port : InterfacePort (Name × Name))
    (route : PreferredRoute) : Except String Unit := do
  let .construct _ args := port.category
    | throw s!"port {port.operation} has no constructor context for {route.name}"
  let receivers := args.filterMap fun argument =>
    match argument with
    | .category value => (CategoryIdentity.encode value).getObjValAs? String "id" |>.toOption
    | _ => none
  unless receivers.contains route.receiver do
    throw s!"no receiver {route.receiver} in the published interface of {port.operation}"
  unless survivingBindings.any (fun (name, receiver, edges) =>
      name == route.name && receiver == route.receiver && edges == route.route) do
    throw s!"no surviving binding of {route.name} on {route.receiver} along {route.route}"

end CasCatalogue
