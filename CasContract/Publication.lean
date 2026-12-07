module

public import CasContract.Interface

public section

open Lean

namespace CasCatalogue

structure PortPayload where
  surface : String
  methodId : String
  shape : String
  callable : Name
  realization : Name
  domain : String
  result : String
  inputForm : String
  inputCallable : Name
  sourceNote : String
  deriving Repr, DecidableEq

def publishedPorts : Array (InterfacePort PortPayload) := #[
  ⟨(.atom ⟨"cat.sets"⟩), 1, "cardinality", "obj.sets.fin", { surface := "cardinality", methodId := "meth.cardinality", shape := "isoInvariant", callable := "CasCatalogue.Foundation.Cardinality.setsCardinality".toName, realization := "CasCatalogue.Foundation.Cardinality.setsCardinalityRealization".toName, domain := "ctor.core", result := "cat.cardinals", inputForm := "obj.sets.fin", inputCallable := "CasCatalogue.Foundation.Objects.fin".toName, sourceNote := "specs/001-sets/spec.md:120-144 version 1 finite universal objects" }⟩,
  ⟨(.atom ⟨"cat.sets"⟩), 2, "cardinality", "obj.sets.integers", { surface := "cardinality", methodId := "meth.cardinality", shape := "isoInvariant", callable := "CasCatalogue.Foundation.Cardinality.setsCardinality".toName, realization := "CasCatalogue.Foundation.Cardinality.setsCardinalityRealization".toName, domain := "ctor.core", result := "cat.cardinals", inputForm := "obj.sets.integers", inputCallable := "CasCatalogue.Foundation.Objects.integers".toName, sourceNote := "specs/001-sets/spec.md:120-144 version 2 named countable carriers" }⟩]

def structuralEdges : Array (String × String × String) := #[
  ("cat.sets", "fun.sets.whole_subset", "ctor.subobjects"),
  ("clf.sets.countable", "clf.sets.countable", "cat.sets"),
  ("clf.sets.enumerated", "clf.sets.enumerated", "cat.sets"),
  ("clf.sets.binary_operation", "clf.sets.binary_operation", "cat.sets"),
  ("clf.magmas.associative", "clf.magmas.associative", "clf.sets.binary_operation"),
  ("cat.monoids", "fun.monoids.semigroup", "clf.magmas.associative"),
  ("cat.groups", "fun.groups.monoid", "cat.monoids"),
  ("cat.additive_magmas", "fun.additive_magmas.forget", "cat.sets"),
  ("cat.additive_semigroups", "fun.additive_semigroups.magma", "cat.additive_magmas"),
  ("cat.additive_monoids", "fun.additive_monoids.underlying", "cat.sets"),
  ("cat.additive_monoids", "fun.additive_monoids.semigroup", "cat.additive_semigroups"),
  ("cat.additive_groups", "fun.additive_groups.additive_monoid", "cat.additive_monoids"),
  ("cat.magmaswithtwooperations", "fun.magmaswithtwooperations.multiplicative_magma", "clf.sets.binary_operation"),
  ("cat.magmaswithtwooperations", "fun.magmaswithtwooperations.additive_magma", "cat.additive_magmas"),
  ("cat.rings", "fun.rings.multiplicative_monoid", "cat.monoids"),
  ("cat.rings", "fun.rings.additive_group", "cat.additive_groups"),
  ("cat.rings", "fun.rings.additive_commutative_monoid", "cat.additive_commutative_monoids"),
  ("cat.rings", "fun.rings.semiring", "cat.semirings"),
  ("cat.commutative_rings", "fun.commutative_rings.ring", "cat.rings"),
  ("cat.commutative_rings", "fun.commutative_rings.multiplicative_commutative_monoid", "cat.commutative_monoids"),
  ("clf.division", "clf.division", "cat.rings"),
  ("fam.modules", "fun.modules.fibre_inclusion", "fam.modules"),
  ("clf.modules_free", "clf.modules_free", "fam.modules"),
  ("clf.modules_finitelygenerated", "clf.modules_finitelygenerated", "fam.modules"),
  ("clf.modules_finiterank", "clf.modules_finiterank", "fam.modules"),
  ("fam.based_module", "fun.based_module.to_free_cover", "fam.free_cover"),
  ("fam.coord", "fun.coord.forget", "fam.modules"),
  ("fam.free_cover_indexed", "fun.free_cover.forget", "fam.modules"),
  ("fam.based_module_indexed", "fun.based_module.forget", "fam.modules"),
  ("fam.modules", "fun.modules.additive_group", "cat.additive_groups"),
  ("ctor.arrow", "ctor.arrow", "ctor.arrow"),
  ("ctor.core", "ctor.core", "ctor.core"),
  ("ctor.slice", "fun.slice_sets.forget", "cat.sets"),
  ("ctor.subobjects", "fun.subobjects_sets.domain", "cat.sets"),
  ("ctor.elements", "fun.module_points.projection", "fam.modules"),
  ("fam.bilin_module", "fun.bilin_module.forget", "fam.modules"),
  ("fam.bilin_module", "fun.bilin_module.fixed_value", "fam.bil_wform"),
  ("fam.bil_wform", "fun.bil_wform.carrier", "fam.modules"),
  ("ctor.subobjects", "fun.subobjects_groups.domain", "cat.groups"),
  ("ctor.arrow", "ctor.arrow", "ctor.arrow"),
  ("cat.cardinals", "fun.cardinals.to_cardinalities", "cat.cardinalities"),
  ("ctor.core", "ctor.core", "ctor.core"),
  ("cat.boolean_algebras", "fun.boolean_algebras.forget", "cat.sets"),
  ("cat.linear_orders", "fun.linear_orders.forget", "cat.sets"),
  ("cat.linear_orders", "fun.linear_orders.to_partial_orders", "cat.partial_orders"),
  ("cat.partial_orders", "fun.partial_orders.forget", "cat.sets"),
  ("ctor.core", "ctor.core", "ctor.core"),
  ("ctor.elements", "fun.pointed_sets.projection", "cat.sets"),
  ("ctor.core", "ctor.core", "ctor.core"),
  ("cat.semirings", "fun.semirings.forget", "cat.sets"),
  ("cat.semirings", "fun.semirings.monoid", "cat.monoids"),
  ("cat.semirings", "fun.semirings.additive_commutative_monoid", "cat.additive_commutative_monoids"),
  ("ctor.coslice", "fun.algebras.forget", "cat.commutative_rings"),
  ("clf.bilin_forms.values", "fun.integral_forms.to_bil", "cat.bilin_forms_over_rings"),
  ("clf.sets.finite", "clf.sets.finite", "cat.sets"),
  ("clf.commutative_rings.field", "clf.commutative_rings.field", "cat.commutative_rings"),
  ("ctor.arrow", "ctor.arrow", "ctor.arrow"),
  ("ctor.subobjects", "fun.subobjects_modules.forget", "ctor.subobjects"),
  ("ctor.arrow", "ctor.arrow", "ctor.arrow"),
  ("ctor.arrow", "ctor.arrow", "ctor.arrow"),
  ("ctor.subobjects", "fun.subobjects_bilin_module.domain", "fam.bilin_module"),
  ("cat.quotients_modules_r", "fun.quotients_modules.codomain", "fam.modules"),
  ("ctor.core", "ctor.core", "ctor.core"),
  ("cat.commutative_monoids", "fun.commutative_monoids.monoid", "cat.monoids"),
  ("cat.additive_commutative_monoids", "fun.additive_commutative_monoids.additive_monoid", "cat.additive_monoids"),
  ("cat.hausdorff_topological_commutative_monoids", "fun.hausdorff_topological_commutative_monoids.additive_commutative_monoid", "cat.additive_commutative_monoids"),
  ("ctor.core", "ctor.core", "ctor.core"),
  ("fam.lattice", "fun.lattice.forget_form", "fam.bilin_module"),
  ("fam.finite_projective_lattice", "fun.finite_projective_lattice.forget", "fam.modules"),
  ("fam.integral_lattice", "fun.integral_lattice.forget_form", "fam.bilin_module"),
  ("fam.coord_lattice", "fun.coord_lattice.to_coord", "fam.coord"),
  ("fam.coord_lattice", "fun.coord_lattice.to_integral", "fam.integral_lattice"),
  ("fam.fraction_field_perfect_finite_projective_lattice", "fun.fraction_field_perfect_finite_projective_lattice.forget", "fam.integral_lattice"),
  ("clf.bilin_module.alternating", "clf.bilin_module.alternating", "fam.bilin_module"),
  ("fam.quad_module", "fun.quad_module.forget", "fam.modules"),
  ("fam.quad_wform", "fun.quad_wform.carrier", "fam.modules"),
  ("clf.modules.torsion_free", "clf.modules.torsion_free", "fam.modules")]

def operationBindings : Array (String × String) := #[
  ("cat.boolean_algebras", "∪"),
  ("cat.boolean_algebras", "∩"),
  ("cat.boolean_algebras", "\\"),
  ("cat.boolean_algebras", "△"),
  ("cat.boolean_algebras", "⊆"),
  ("cat.partial_orders", "≤"),
  ("cat.linear_orders", "≤"),
  ("cat.linear_orders", "<"),
  ("cat.magmas", "·"),
  ("cat.additive_magmas", "+"),
  ("cat.monoids", "·"),
  ("cat.monoids", "^"),
  ("cat.monoids", "1"),
  ("cat.groups", "⁻¹"),
  ("cat.additive_monoids", "+"),
  ("cat.additive_monoids", "0"),
  ("cat.additive_groups", "-"),
  ("cat.semirings", "·"),
  ("cat.semirings", "+"),
  ("cat.semirings", "^"),
  ("cat.rings", "·"),
  ("cat.rings", "+"),
  ("cat.rings", "^"),
  ("cat.rings", "-"),
  ("cat.additive_groups", "+"),
  ("cat.additive_groups", "0"),
  ("cat.modules_r", "0"),
  ("cat.modules_total", "•"),
  ("cat.modules_r", "•")]

def binds (category name : String) : Bool :=
  operationBindings.any fun entry => entry.1 == category && entry.2 == name

def walk : String → List String → Option (List String × String)
  | current, [] => some ([], current)
  | current, label :: rest =>
    match structuralEdges.find? (fun edge => edge.1 == current && edge.2.1 == label) with
    | none => none
    | some edge =>
      match walk edge.2.2 rest with
      | none => none
      | some (sources, target) => some (current :: sources, target)

def survives (receiver : String) (labels : Array String) (name : String) : Bool :=
  match walk receiver labels.toList with
  | none => false
  | some (sources, target) =>
    binds target name && !sources.any fun category => binds category name

def publicationRoute (_port : InterfacePort PortPayload)
    (route : PreferredRoute) : Except String Unit := do
  unless survives route.receiver route.route route.name do
    throw s!"no surviving binding of {route.name} on {route.receiver} along {route.route}"

end CasCatalogue
