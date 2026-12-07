module

public import CasContract.Interface
public import LeanCategories.Catalogue

public section

open Lean

namespace CasCatalogue

structure FunctorAction where
  source : CategoryExpr
  target : CategoryExpr
  declaration : Name
  realization : Name
  deriving Repr

structure PortPayload where
  methodId : String
  surface : String
  shape : String
  owner : CategoryExpr
  functorId : String
  functor : FunctorAction
  inputId : String
  inputExpression : CategoryExpr
  inputDeclaration : Name
  deriving Repr

def publishedPorts : Array (InterfacePort PortPayload) := #[
  ⟨(.atom ⟨"cat.sets"⟩), 1, "cardinality", "obj.sets.fin", { methodId := "meth.cardinality", surface := "cardinality", shape := "isoInvariant", owner := (.atom ⟨"cat.sets"⟩), functorId := "fun.sets.cardinality", functor := ⟨(.construct ⟨"ctor.core"⟩ #[(.category (.atom ⟨"cat.sets"⟩))]), (.atom ⟨"cat.cardinals"⟩), "CasCatalogue.Foundation.Cardinality.setsCardinality".toName, "CasCatalogue.Foundation.Cardinality.setsCardinalityRealization".toName⟩, inputId := "obj.sets.fin", inputExpression := (.atom ⟨"cat.sets"⟩), inputDeclaration := "CasCatalogue.Foundation.Objects.fin".toName }⟩,
  ⟨(.atom ⟨"cat.sets"⟩), 2, "cardinality", "obj.sets.integers", { methodId := "meth.cardinality", surface := "cardinality", shape := "isoInvariant", owner := (.atom ⟨"cat.sets"⟩), functorId := "fun.sets.cardinality", functor := ⟨(.construct ⟨"ctor.core"⟩ #[(.category (.atom ⟨"cat.sets"⟩))]), (.atom ⟨"cat.cardinals"⟩), "CasCatalogue.Foundation.Cardinality.setsCardinality".toName, "CasCatalogue.Foundation.Cardinality.setsCardinalityRealization".toName⟩, inputId := "obj.sets.integers", inputExpression := (.atom ⟨"cat.sets"⟩), inputDeclaration := "CasCatalogue.Foundation.Objects.integers".toName }⟩]

def structuralEdges : Array (CategoryExpr × EdgeRef × CategoryExpr) := #[
  ((.atom ⟨"cat.sets"⟩), (.functor ⟨"fun.sets.whole_subset"⟩), (.construct ⟨"ctor.subobjects"⟩ #[(.category (.atom ⟨"cat.sets"⟩))])),
  ((.classifierTotal ⟨"clf.sets.countable"⟩), (.classifierForget ⟨"clf.sets.countable"⟩), (.atom ⟨"cat.sets"⟩)),
  ((.classifierTotal ⟨"clf.sets.enumerated"⟩), (.classifierForget ⟨"clf.sets.enumerated"⟩), (.atom ⟨"cat.sets"⟩)),
  ((.classifierTotal ⟨"clf.sets.binary_operation"⟩), (.classifierForget ⟨"clf.sets.binary_operation"⟩), (.atom ⟨"cat.sets"⟩)),
  ((.classifierTotal ⟨"clf.magmas.associative"⟩), (.classifierForget ⟨"clf.magmas.associative"⟩), (.classifierTotal ⟨"clf.sets.binary_operation"⟩)),
  ((.atom ⟨"cat.monoids"⟩), (.functor ⟨"fun.monoids.semigroup"⟩), (.classifierTotal ⟨"clf.magmas.associative"⟩)),
  ((.atom ⟨"cat.groups"⟩), (.functor ⟨"fun.groups.monoid"⟩), (.atom ⟨"cat.monoids"⟩)),
  ((.atom ⟨"cat.additive_magmas"⟩), (.functor ⟨"fun.additive_magmas.forget"⟩), (.atom ⟨"cat.sets"⟩)),
  ((.atom ⟨"cat.additive_semigroups"⟩), (.functor ⟨"fun.additive_semigroups.magma"⟩), (.atom ⟨"cat.additive_magmas"⟩)),
  ((.atom ⟨"cat.additive_monoids"⟩), (.functor ⟨"fun.additive_monoids.underlying"⟩), (.atom ⟨"cat.sets"⟩)),
  ((.atom ⟨"cat.additive_monoids"⟩), (.functor ⟨"fun.additive_monoids.semigroup"⟩), (.atom ⟨"cat.additive_semigroups"⟩)),
  ((.atom ⟨"cat.additive_groups"⟩), (.functor ⟨"fun.additive_groups.additive_monoid"⟩), (.atom ⟨"cat.additive_monoids"⟩)),
  ((.atom ⟨"cat.magmaswithtwooperations"⟩), (.functor ⟨"fun.magmaswithtwooperations.multiplicative_magma"⟩), (.classifierTotal ⟨"clf.sets.binary_operation"⟩)),
  ((.atom ⟨"cat.magmaswithtwooperations"⟩), (.functor ⟨"fun.magmaswithtwooperations.additive_magma"⟩), (.atom ⟨"cat.additive_magmas"⟩)),
  ((.atom ⟨"cat.rings"⟩), (.functor ⟨"fun.rings.multiplicative_monoid"⟩), (.atom ⟨"cat.monoids"⟩)),
  ((.atom ⟨"cat.rings"⟩), (.functor ⟨"fun.rings.additive_group"⟩), (.atom ⟨"cat.additive_groups"⟩)),
  ((.atom ⟨"cat.rings"⟩), (.functor ⟨"fun.rings.additive_commutative_monoid"⟩), (.atom ⟨"cat.additive_commutative_monoids"⟩)),
  ((.atom ⟨"cat.rings"⟩), (.functor ⟨"fun.rings.semiring"⟩), (.atom ⟨"cat.semirings"⟩)),
  ((.atom ⟨"cat.commutative_rings"⟩), (.functor ⟨"fun.commutative_rings.ring"⟩), (.atom ⟨"cat.rings"⟩)),
  ((.atom ⟨"cat.commutative_rings"⟩), (.functor ⟨"fun.commutative_rings.multiplicative_commutative_monoid"⟩), (.atom ⟨"cat.commutative_monoids"⟩)),
  ((.classifierTotal ⟨"clf.division"⟩), (.classifierForget ⟨"clf.division"⟩), (.atom ⟨"cat.rings"⟩)),
  ((.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)]), (.functor ⟨"fun.modules.fibre_inclusion"⟩), (.familyTotal ⟨"fam.modules"⟩)),
  ((.classifierTotal ⟨"clf.modules_free"⟩), (.classifierForget ⟨"clf.modules_free"⟩), (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)])),
  ((.classifierTotal ⟨"clf.modules_finitelygenerated"⟩), (.classifierForget ⟨"clf.modules_finitelygenerated"⟩), (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)])),
  ((.classifierTotal ⟨"clf.modules_finiterank"⟩), (.classifierForget ⟨"clf.modules_finiterank"⟩), (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)])),
  ((.familyApp ⟨"fam.based_module"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"n"⟩)]), (.functor ⟨"fun.based_module.to_free_cover"⟩), (.familyApp ⟨"fam.free_cover"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"n"⟩)])),
  ((.familyApp ⟨"fam.coord"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"n"⟩)]), (.functor ⟨"fun.coord.forget"⟩), (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)])),
  ((.familyApp ⟨"fam.free_cover_indexed"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"I"⟩)]), (.functor ⟨"fun.free_cover.forget"⟩), (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)])),
  ((.familyApp ⟨"fam.based_module_indexed"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"I"⟩)]), (.functor ⟨"fun.based_module.forget"⟩), (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)])),
  ((.familyTotal ⟨"fam.modules"⟩), (.functor ⟨"fun.modules.additive_group"⟩), (.atom ⟨"cat.additive_groups"⟩)),
  ((.construct ⟨"ctor.arrow"⟩ #[(.category (.atom ⟨"cat.sets"⟩))]), (.constructMap ⟨"ctor.arrow"⟩ (.functor ⟨"fun.sets.whole_subset"⟩)), (.construct ⟨"ctor.arrow"⟩ #[(.category (.construct ⟨"ctor.subobjects"⟩ #[(.category (.atom ⟨"cat.sets"⟩))]))])),
  ((.construct ⟨"ctor.core"⟩ #[(.category (.atom ⟨"cat.sets"⟩))]), (.constructMap ⟨"ctor.core"⟩ (.functor ⟨"fun.sets.whole_subset"⟩)), (.construct ⟨"ctor.core"⟩ #[(.category (.construct ⟨"ctor.subobjects"⟩ #[(.category (.atom ⟨"cat.sets"⟩))]))])),
  ((.construct ⟨"ctor.slice"⟩ #[(.category (.atom ⟨"cat.sets"⟩)), (.object ⟨"X"⟩)]), (.functor ⟨"fun.slice_sets.forget"⟩), (.atom ⟨"cat.sets"⟩)),
  ((.construct ⟨"ctor.subobjects"⟩ #[(.category (.atom ⟨"cat.sets"⟩))]), (.functor ⟨"fun.subobjects_sets.domain"⟩), (.atom ⟨"cat.sets"⟩)),
  ((.construct ⟨"ctor.elements"⟩ #[(.category (.familyTotal ⟨"fam.modules"⟩)), (.functor ⟨"fun.modules.underlying"⟩)]), (.functor ⟨"fun.module_points.projection"⟩), (.familyTotal ⟨"fam.modules"⟩)),
  ((.familyApp ⟨"fam.bilin_module"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)]), (.functor ⟨"fun.bilin_module.forget"⟩), (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)])),
  ((.familyApp ⟨"fam.bilin_module"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)]), (.functor ⟨"fun.bilin_module.fixed_value"⟩), (.familyApp ⟨"fam.bil_wform"⟩ #[(.variable ⟨"R"⟩)])),
  ((.familyApp ⟨"fam.bil_wform"⟩ #[(.variable ⟨"R"⟩)]), (.functor ⟨"fun.bil_wform.carrier"⟩), (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)])),
  ((.construct ⟨"ctor.subobjects"⟩ #[(.category (.atom ⟨"cat.groups"⟩))]), (.functor ⟨"fun.subobjects_groups.domain"⟩), (.atom ⟨"cat.groups"⟩)),
  ((.construct ⟨"ctor.arrow"⟩ #[(.category (.atom ⟨"cat.groups"⟩))]), (.constructMap ⟨"ctor.arrow"⟩ (.functor ⟨"fun.groups.monoid"⟩)), (.construct ⟨"ctor.arrow"⟩ #[(.category (.atom ⟨"cat.monoids"⟩))])),
  ((.atom ⟨"cat.cardinals"⟩), (.functor ⟨"fun.cardinals.to_cardinalities"⟩), (.atom ⟨"cat.cardinalities"⟩)),
  ((.construct ⟨"ctor.core"⟩ #[(.category (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)]))]), (.constructMap ⟨"ctor.core"⟩ (.functor ⟨"fun.modules.fibre_inclusion"⟩)), (.construct ⟨"ctor.core"⟩ #[(.category (.familyTotal ⟨"fam.modules"⟩))])),
  ((.atom ⟨"cat.boolean_algebras"⟩), (.functor ⟨"fun.boolean_algebras.forget"⟩), (.atom ⟨"cat.sets"⟩)),
  ((.atom ⟨"cat.linear_orders"⟩), (.functor ⟨"fun.linear_orders.forget"⟩), (.atom ⟨"cat.sets"⟩)),
  ((.atom ⟨"cat.linear_orders"⟩), (.functor ⟨"fun.linear_orders.to_partial_orders"⟩), (.atom ⟨"cat.partial_orders"⟩)),
  ((.atom ⟨"cat.partial_orders"⟩), (.functor ⟨"fun.partial_orders.forget"⟩), (.atom ⟨"cat.sets"⟩)),
  ((.construct ⟨"ctor.core"⟩ #[(.category (.atom ⟨"cat.groups"⟩))]), (.constructMap ⟨"ctor.core"⟩ (.functor ⟨"fun.groups.monoid"⟩)), (.construct ⟨"ctor.core"⟩ #[(.category (.atom ⟨"cat.monoids"⟩))])),
  ((.construct ⟨"ctor.elements"⟩ #[(.category (.atom ⟨"cat.sets"⟩)), (.functor ⟨"fun.sets.identity"⟩)]), (.functor ⟨"fun.pointed_sets.projection"⟩), (.atom ⟨"cat.sets"⟩)),
  ((.construct ⟨"ctor.core"⟩ #[(.category (.construct ⟨"ctor.elements"⟩ #[(.category (.atom ⟨"cat.sets"⟩)), (.functor ⟨"fun.sets.identity"⟩)]))]), (.constructMap ⟨"ctor.core"⟩ (.functor ⟨"fun.pointed_sets.projection"⟩)), (.construct ⟨"ctor.core"⟩ #[(.category (.atom ⟨"cat.sets"⟩))])),
  ((.atom ⟨"cat.semirings"⟩), (.functor ⟨"fun.semirings.forget"⟩), (.atom ⟨"cat.sets"⟩)),
  ((.atom ⟨"cat.semirings"⟩), (.functor ⟨"fun.semirings.monoid"⟩), (.atom ⟨"cat.monoids"⟩)),
  ((.atom ⟨"cat.semirings"⟩), (.functor ⟨"fun.semirings.additive_commutative_monoid"⟩), (.atom ⟨"cat.additive_commutative_monoids"⟩)),
  ((.construct ⟨"ctor.coslice"⟩ #[(.category (.atom ⟨"cat.commutative_rings"⟩)), (.object ⟨"X"⟩)]), (.functor ⟨"fun.algebras.forget"⟩), (.atom ⟨"cat.commutative_rings"⟩)),
  ((.refine (.atom ⟨"cat.commutative_rings"⟩) ⟨"clf.bilin_forms.values"⟩), (.functor ⟨"fun.integral_forms.to_bil"⟩), (.atom ⟨"cat.bilin_forms_over_rings"⟩)),
  ((.classifierTotal ⟨"clf.sets.finite"⟩), (.classifierForget ⟨"clf.sets.finite"⟩), (.atom ⟨"cat.sets"⟩)),
  ((.classifierTotal ⟨"clf.commutative_rings.field"⟩), (.classifierForget ⟨"clf.commutative_rings.field"⟩), (.atom ⟨"cat.commutative_rings"⟩)),
  ((.construct ⟨"ctor.arrow"⟩ #[(.category (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)]))]), (.constructMap ⟨"ctor.arrow"⟩ (.functor ⟨"fun.modules.fibre_inclusion"⟩)), (.construct ⟨"ctor.arrow"⟩ #[(.category (.familyTotal ⟨"fam.modules"⟩))])),
  ((.construct ⟨"ctor.subobjects"⟩ #[(.category (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)]))]), (.functor ⟨"fun.subobjects_modules.forget"⟩), (.construct ⟨"ctor.subobjects"⟩ #[(.category (.atom ⟨"cat.sets"⟩))])),
  ((.construct ⟨"ctor.arrow"⟩ #[(.category (.familyApp ⟨"fam.bilin_module"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)]))]), (.constructMap ⟨"ctor.arrow"⟩ (.functor ⟨"fun.bilin_module.forget"⟩)), (.construct ⟨"ctor.arrow"⟩ #[(.category (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)]))])),
  ((.construct ⟨"ctor.arrow"⟩ #[(.category (.familyApp ⟨"fam.bilin_module"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)]))]), (.constructMap ⟨"ctor.arrow"⟩ (.functor ⟨"fun.bilin_module.fixed_value"⟩)), (.construct ⟨"ctor.arrow"⟩ #[(.category (.familyApp ⟨"fam.bil_wform"⟩ #[(.variable ⟨"R"⟩)]))])),
  ((.construct ⟨"ctor.subobjects"⟩ #[(.category (.familyApp ⟨"fam.bilin_module"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)]))]), (.functor ⟨"fun.subobjects_bilin_module.domain"⟩), (.familyApp ⟨"fam.bilin_module"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)])),
  ((.atom ⟨"cat.quotients_modules_r"⟩), (.functor ⟨"fun.quotients_modules.codomain"⟩), (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)])),
  ((.construct ⟨"ctor.core"⟩ #[(.category (.construct ⟨"ctor.subobjects"⟩ #[(.category (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)]))]))]), (.constructMap ⟨"ctor.core"⟩ (.functor ⟨"fun.subobjects_modules.forget"⟩)), (.construct ⟨"ctor.core"⟩ #[(.category (.construct ⟨"ctor.subobjects"⟩ #[(.category (.atom ⟨"cat.sets"⟩))]))])),
  ((.atom ⟨"cat.commutative_monoids"⟩), (.functor ⟨"fun.commutative_monoids.monoid"⟩), (.atom ⟨"cat.monoids"⟩)),
  ((.atom ⟨"cat.additive_commutative_monoids"⟩), (.functor ⟨"fun.additive_commutative_monoids.additive_monoid"⟩), (.atom ⟨"cat.additive_monoids"⟩)),
  ((.atom ⟨"cat.hausdorff_topological_commutative_monoids"⟩), (.functor ⟨"fun.hausdorff_topological_commutative_monoids.additive_commutative_monoid"⟩), (.atom ⟨"cat.additive_commutative_monoids"⟩)),
  ((.construct ⟨"ctor.core"⟩ #[(.category (.construct ⟨"ctor.subobjects"⟩ #[(.category (.atom ⟨"cat.sets"⟩))]))]), (.constructMap ⟨"ctor.core"⟩ (.functor ⟨"fun.subobjects_sets.domain"⟩)), (.construct ⟨"ctor.core"⟩ #[(.category (.atom ⟨"cat.sets"⟩))])),
  ((.familyApp ⟨"fam.lattice"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)]), (.functor ⟨"fun.lattice.forget_form"⟩), (.familyApp ⟨"fam.bilin_module"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)])),
  ((.familyApp ⟨"fam.finite_projective_lattice"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)]), (.functor ⟨"fun.finite_projective_lattice.forget"⟩), (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)])),
  ((.familyApp ⟨"fam.integral_lattice"⟩ #[(.variable ⟨"R"⟩)]), (.functor ⟨"fun.integral_lattice.forget_form"⟩), (.familyApp ⟨"fam.bilin_module"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)])),
  ((.familyApp ⟨"fam.coord_lattice"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"n"⟩)]), (.functor ⟨"fun.coord_lattice.to_coord"⟩), (.familyApp ⟨"fam.coord"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"n"⟩)])),
  ((.familyApp ⟨"fam.coord_lattice"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"n"⟩)]), (.functor ⟨"fun.coord_lattice.to_integral"⟩), (.familyApp ⟨"fam.integral_lattice"⟩ #[(.variable ⟨"R"⟩)])),
  ((.familyApp ⟨"fam.fraction_field_perfect_finite_projective_lattice"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"domain"⟩)]), (.functor ⟨"fun.fraction_field_perfect_finite_projective_lattice.forget"⟩), (.familyApp ⟨"fam.integral_lattice"⟩ #[(.variable ⟨"R"⟩)])),
  ((.classifierTotal ⟨"clf.bilin_module.alternating"⟩), (.classifierForget ⟨"clf.bilin_module.alternating"⟩), (.familyApp ⟨"fam.bilin_module"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)])),
  ((.familyApp ⟨"fam.quad_module"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)]), (.functor ⟨"fun.quad_module.forget"⟩), (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)])),
  ((.familyApp ⟨"fam.quad_wform"⟩ #[(.variable ⟨"R"⟩)]), (.functor ⟨"fun.quad_wform.carrier"⟩), (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)])),
  ((.classifierTotal ⟨"clf.modules.torsion_free"⟩), (.classifierForget ⟨"clf.modules.torsion_free"⟩), (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)]))]

def operationBindings : Array (CategoryExpr × String) := #[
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

def edgeLabel : EdgeRef → String
  | .functor id => id.raw
  | .classifierForget id => id.raw
  | .constructMap constructor _ => constructor.raw

structure CategoryRow where
  id : String
  expression : CategoryExpr
  deriving Repr

def categoryRows : Array CategoryRow := #[
  ("cat.sets", (.atom ⟨"cat.sets"⟩)),
  ("cat.countable_sets", (.classifierTotal ⟨"clf.sets.countable"⟩)),
  ("cat.enumerated_sets", (.classifierTotal ⟨"clf.sets.enumerated"⟩)),
  ("cat.partially_ordered_sets", (.atom ⟨"cat.partially_ordered_sets"⟩)),
  ("cat.totally_ordered_sets", (.atom ⟨"cat.totally_ordered_sets"⟩)),
  ("cat.magmas", (.classifierTotal ⟨"clf.sets.binary_operation"⟩)),
  ("cat.semigroups", (.classifierTotal ⟨"clf.magmas.associative"⟩)),
  ("cat.monoids", (.atom ⟨"cat.monoids"⟩)),
  ("cat.groups", (.atom ⟨"cat.groups"⟩)),
  ("cat.additive_magmas", (.atom ⟨"cat.additive_magmas"⟩)),
  ("cat.additive_semigroups", (.atom ⟨"cat.additive_semigroups"⟩)),
  ("cat.additive_monoids", (.atom ⟨"cat.additive_monoids"⟩)),
  ("cat.additive_groups", (.atom ⟨"cat.additive_groups"⟩)),
  ("cat.magmaswithtwooperations", (.atom ⟨"cat.magmaswithtwooperations"⟩)),
  ("cat.crystals", (.opaque ⟨"cat.crystals"⟩)),
  ("cat.rings", (.atom ⟨"cat.rings"⟩)),
  ("cat.commutative_rings", (.atom ⟨"cat.commutative_rings"⟩)),
  ("cat.division_rings", (.classifierTotal ⟨"clf.division"⟩)),
  ("cat.modules_r", (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)])),
  ("cat.freemodules", (.classifierTotal ⟨"clf.modules_free"⟩)),
  ("cat.finitelygeneratedmodules", (.classifierTotal ⟨"clf.modules_finitelygenerated"⟩)),
  ("cat.finiterankmodules", (.classifierTotal ⟨"clf.modules_finiterank"⟩)),
  ("cat.free_cover", (.familyApp ⟨"fam.free_cover"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"n"⟩)])),
  ("cat.based_module", (.familyApp ⟨"fam.based_module"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"n"⟩)])),
  ("cat.coord", (.familyApp ⟨"fam.coord"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"n"⟩)])),
  ("cat.free_cover_indexed", (.familyApp ⟨"fam.free_cover_indexed"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"I"⟩)])),
  ("cat.based_module_indexed", (.familyApp ⟨"fam.based_module_indexed"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"I"⟩)])),
  ("cat.coord_indexed", (.familyApp ⟨"fam.coord_indexed"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"I"⟩)])),
  ("cat.modules_total", (.familyTotal ⟨"fam.modules"⟩)),
  ("cat.arrows_sets", (.construct ⟨"ctor.arrow"⟩ #[(.category (.atom ⟨"cat.sets"⟩))])),
  ("cat.core_sets", (.construct ⟨"ctor.core"⟩ #[(.category (.atom ⟨"cat.sets"⟩))])),
  ("cat.slice_sets", (.construct ⟨"ctor.slice"⟩ #[(.category (.atom ⟨"cat.sets"⟩)), (.object ⟨"X"⟩)])),
  ("cat.coslice_sets", (.construct ⟨"ctor.coslice"⟩ #[(.category (.atom ⟨"cat.sets"⟩)), (.object ⟨"X"⟩)])),
  ("cat.subobjects_sets", (.construct ⟨"ctor.subobjects"⟩ #[(.category (.atom ⟨"cat.sets"⟩))])),
  ("cat.module_points", (.construct ⟨"ctor.elements"⟩ #[(.category (.familyTotal ⟨"fam.modules"⟩)), (.functor ⟨"fun.modules.underlying"⟩)])),
  ("cat.endofunctors_sets", (.construct ⟨"ctor.functor_category"⟩ #[(.category (.atom ⟨"cat.sets"⟩)), (.category (.atom ⟨"cat.sets"⟩))])),
  ("cat.bilin_module", (.familyApp ⟨"fam.bilin_module"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)])),
  ("cat.bil_wform", (.familyApp ⟨"fam.bil_wform"⟩ #[(.variable ⟨"R"⟩)])),
  ("cat.subobjects_groups", (.construct ⟨"ctor.subobjects"⟩ #[(.category (.atom ⟨"cat.groups"⟩))])),
  ("cat.arrows_groups", (.construct ⟨"ctor.arrow"⟩ #[(.category (.atom ⟨"cat.groups"⟩))])),
  ("cat.cardinals", (.atom ⟨"cat.cardinals"⟩)),
  ("cat.cardinalities", (.atom ⟨"cat.cardinalities"⟩)),
  ("cat.core_modules_r", (.construct ⟨"ctor.core"⟩ #[(.category (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)]))])),
  ("cat.boolean_algebras", (.atom ⟨"cat.boolean_algebras"⟩)),
  ("cat.linear_orders", (.atom ⟨"cat.linear_orders"⟩)),
  ("cat.partial_orders", (.atom ⟨"cat.partial_orders"⟩)),
  ("cat.core_groups", (.construct ⟨"ctor.core"⟩ #[(.category (.atom ⟨"cat.groups"⟩))])),
  ("cat.pointed_sets", (.construct ⟨"ctor.elements"⟩ #[(.category (.atom ⟨"cat.sets"⟩)), (.functor ⟨"fun.sets.identity"⟩)])),
  ("cat.core_pointed_sets", (.construct ⟨"ctor.core"⟩ #[(.category (.construct ⟨"ctor.elements"⟩ #[(.category (.atom ⟨"cat.sets"⟩)), (.functor ⟨"fun.sets.identity"⟩)]))])),
  ("cat.semirings", (.atom ⟨"cat.semirings"⟩)),
  ("cat.algebras", (.construct ⟨"ctor.coslice"⟩ #[(.category (.atom ⟨"cat.commutative_rings"⟩)), (.object ⟨"X"⟩)])),
  ("cat.modules_over_rings_ext", (.atom ⟨"cat.modules_over_rings_ext"⟩)),
  ("cat.bilin_forms_over_rings", (.atom ⟨"cat.bilin_forms_over_rings"⟩)),
  ("cat.integral_forms", (.refine (.atom ⟨"cat.commutative_rings"⟩) ⟨"clf.bilin_forms.values"⟩)),
  ("cat.lattices_over_rings", (.refine (.atom ⟨"cat.bilin_forms_over_rings"⟩) ⟨"clf.bilin_forms.lattice"⟩)),
  ("cat.integral_lattices", (.refine (.refine (.atom ⟨"cat.commutative_rings"⟩) ⟨"clf.bilin_forms.values"⟩) ⟨"clf.bilin_forms.lattice"⟩)),
  ("cat.ordinals", (.atom ⟨"cat.ordinals"⟩)),
  ("cat.finite_sets", (.classifierTotal ⟨"clf.sets.finite"⟩)),
  ("cat.fields", (.classifierTotal ⟨"clf.commutative_rings.field"⟩)),
  ("cat.arrows_modules_r", (.construct ⟨"ctor.arrow"⟩ #[(.category (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)]))])),
  ("cat.subobjects_modules_r", (.construct ⟨"ctor.subobjects"⟩ #[(.category (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)]))])),
  ("cat.arrows_bilin_module", (.construct ⟨"ctor.arrow"⟩ #[(.category (.familyApp ⟨"fam.bilin_module"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)]))])),
  ("cat.subobjects_bilin_module", (.construct ⟨"ctor.subobjects"⟩ #[(.category (.familyApp ⟨"fam.bilin_module"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)]))])),
  ("cat.quotients_modules_r", (.atom ⟨"cat.quotients_modules_r"⟩)),
  ("cat.ideals_r", (.atom ⟨"cat.ideals_r"⟩)),
  ("cat.core_subobjects_modules_r", (.construct ⟨"ctor.core"⟩ #[(.category (.construct ⟨"ctor.subobjects"⟩ #[(.category (.familyApp ⟨"fam.modules"⟩ #[(.variable ⟨"R"⟩)]))]))])),
  ("cat.commutative_monoids", (.atom ⟨"cat.commutative_monoids"⟩)),
  ("cat.additive_commutative_monoids", (.atom ⟨"cat.additive_commutative_monoids"⟩)),
  ("cat.hausdorff_topological_commutative_monoids", (.atom ⟨"cat.hausdorff_topological_commutative_monoids"⟩)),
  ("cat.schemes", (.atom ⟨"cat.schemes"⟩)),
  ("cat.schemes_over", (.construct ⟨"ctor.slice"⟩ #[(.category (.atom ⟨"cat.schemes"⟩)), (.object ⟨"X"⟩)])),
  ("cat.schemes_over_ring", (.familyApp ⟨"family.schemes_over_ring"⟩ #[(.variable ⟨"R"⟩)])),
  ("cat.walking_pair", (.atom ⟨"cat.walking_pair"⟩)),
  ("cat.sets.pair_diagrams", (.construct ⟨"ctor.functor_category"⟩ #[(.category (.atom ⟨"cat.walking_pair"⟩)), (.category (.atom ⟨"cat.sets"⟩))])),
  ("cat.core_subobjects_sets", (.construct ⟨"ctor.core"⟩ #[(.category (.construct ⟨"ctor.subobjects"⟩ #[(.category (.atom ⟨"cat.sets"⟩))]))])),
  ("cat.subsets.point_predicates", (.construct ⟨"ctor.elements"⟩ #[(.category (.construct ⟨"ctor.core"⟩ #[(.category (.construct ⟨"ctor.subobjects"⟩ #[(.category (.atom ⟨"cat.sets"⟩))]))])), (.functor ⟨"fun.subsets.point_predicates"⟩)])),
  ("cat.subsets.subset_predicates", (.construct ⟨"ctor.elements"⟩ #[(.category (.construct ⟨"ctor.core"⟩ #[(.category (.construct ⟨"ctor.subobjects"⟩ #[(.category (.atom ⟨"cat.sets"⟩))]))])), (.functor ⟨"fun.subsets.subset_predicates"⟩)])),
  ("cat.finite_projective_lattices_over_rings", (.refine (.refine (.atom ⟨"cat.bilin_forms_over_rings"⟩) ⟨"clf.bilin_forms.lattice"⟩) ⟨"clf.bilin_forms.finite"⟩)),
  ("cat.finite_free_lattices_over_rings", (.refine (.refine (.refine (.atom ⟨"cat.bilin_forms_over_rings"⟩) ⟨"clf.bilin_forms.lattice"⟩) ⟨"clf.bilin_forms.finite"⟩) ⟨"clf.bilin_forms.free"⟩)),
  ("cat.unimodular_lattices_over_rings", (.refine (.refine (.atom ⟨"cat.bilin_forms_over_rings"⟩) ⟨"clf.bilin_forms.lattice"⟩) ⟨"clf.bilin_forms.unimodular"⟩)),
  ("cat.even_integral_lattices", (.refine (.refine (.refine (.atom ⟨"cat.commutative_rings"⟩) ⟨"clf.bilin_forms.values"⟩) ⟨"clf.bilin_forms.lattice"⟩) ⟨"clf.bilin_forms.even"⟩)),
  ("cat.lattice", (.familyApp ⟨"fam.lattice"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)])),
  ("cat.finite_projective_lattice", (.familyApp ⟨"fam.finite_projective_lattice"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)])),
  ("cat.finite_free_lattice", (.familyApp ⟨"fam.finite_free_lattice"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)])),
  ("cat.even_lattice", (.familyApp ⟨"fam.even_lattice"⟩ #[(.variable ⟨"R"⟩)])),
  ("cat.definite_lattice", (.atom ⟨"cat.definite_lattice"⟩)),
  ("cat.indefinite_lattice", (.atom ⟨"cat.indefinite_lattice"⟩)),
  ("cat.integral_lattice", (.familyApp ⟨"fam.integral_lattice"⟩ #[(.variable ⟨"R"⟩)])),
  ("cat.coord_lattice", (.familyApp ⟨"fam.coord_lattice"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"n"⟩)])),
  ("cat.fraction_field_perfect_finite_projective_lattice", (.familyApp ⟨"fam.fraction_field_perfect_finite_projective_lattice"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"domain"⟩)])),
  ("cat.unimodular_lattice", (.familyApp ⟨"fam.unimodular_lattice"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"domain"⟩)])),
  ("cat.alternating_forms", (.classifierTotal ⟨"clf.bilin_module.alternating"⟩)),
  ("cat.quad_module", (.familyApp ⟨"fam.quad_module"⟩ #[(.variable ⟨"R"⟩), (.variable ⟨"W"⟩)])),
  ("cat.quad_wform", (.familyApp ⟨"fam.quad_wform"⟩ #[(.variable ⟨"R"⟩)])),
  ("cat.torsion_free_modules", (.classifierTotal ⟨"clf.modules.torsion_free"⟩)),
  ("cat.quad_forms_over_rings", (.atom ⟨"cat.quad_forms_over_rings"⟩))]

def ownerId? (owner : CategoryExpr) : Option String :=
  match categoryRows.filter (fun row => row.expression.syntacticEq owner) with
  | #[row] => some row.id
  | _ => none

def binds (owner : CategoryExpr) (name : String) : Bool :=
  match ownerId? owner with
  | none => false
  | some id => operationBindings.any fun entry => entry.1 == id && entry.2 == name

def edgeFrom? (current : CategoryExpr) (ref : EdgeRef) : Option CategoryExpr :=
  (structuralEdges.find? fun edge => edge.1.syntacticEq current && edge.2.1 == ref).map (·.2.2)

def routeTarget? (source : CategoryExpr) (refs : Array EdgeRef) : Option CategoryExpr :=
  refs.foldlM (fun current ref => edgeFrom? current ref) source

def survivingRoute (name : String) (source : CategoryExpr)
    (refs : Array EdgeRef) : Bool :=
  match routeTarget? source refs with
  | none => false
  | some reached =>
    binds reached name &&
      (List.range refs.size).all fun i =>
        match routeTarget? source (refs.extract 0 i) with
        | none => true
        | some earlier => !binds earlier name

def decodeReceiver : String → Option CategoryExpr
  | "cat.sets" => some (.atom ⟨"cat.sets"⟩)
  | "cat.groups" => some (.atom ⟨"cat.groups"⟩)
  | "cat.rings" => some (.atom ⟨"cat.rings"⟩)
  | "cat.monoids" => some (.atom ⟨"cat.monoids"⟩)
  | "cat.semirings" => some (.atom ⟨"cat.semirings"⟩)
  | "cat.magmas" => some (.atom ⟨"cat.magmas"⟩)
  | "cat.commutative_rings" => some (.atom ⟨"cat.commutative_rings"⟩)
  | "cat.commutative_monoids" => some (.atom ⟨"cat.commutative_monoids"⟩)
  | "cat.division_rings" => some (.atom ⟨"cat.division_rings"⟩)
  | _ => none

def decodeEdge (receiver : CategoryExpr) (label : String) : Option EdgeRef :=
  (structuralEdges.filterMap fun edge =>
    if edge.1.syntacticEq receiver && edgeLabel edge.2.1 == label
    then some edge.2.1 else none)[0]?

def publicationRoute (port : InterfacePort PortPayload)
    (route : PreferredRoute) : Except String Unit := do
  let some receiver := decodeReceiver route.receiver
    | throw s!"unknown receiver identifier {route.receiver}"
  unless port.payload.owner.syntacticEq port.category do
    throw s!"the published port disagrees with its own owner"
  let mut refs : Array EdgeRef := #[]
  for label in route.route do
    let some ref := decodeEdge receiver label
      | throw s!"no edge labelled {label} from {route.receiver}"
    refs := refs.push ref
  unless survivingRoute route.name receiver refs do
    throw s!"no surviving binding of {route.name} on {route.receiver} along {route.route}"

end CasCatalogue
