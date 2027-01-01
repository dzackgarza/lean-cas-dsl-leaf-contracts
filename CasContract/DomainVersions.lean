module

public import CasContract.Registration

public section

open Lean

namespace CasCatalogue

/-- A published input form and the category-local version that supports it. -/
structure DomainEntry where
  form : String
  declaration : Name
  version : Nat
  domainClass : String
  deriving Repr, DecidableEq

/-- The pinned source is
    dzackgarza/lean-cas-dsl-leaves@d6917c522bec6891d055cbc07401836c00b7af5b:specs/001-sets/spec.md,
    SHA-256 e4cf27f9a12620ce0162b27f384347a4a034fb60e5d5641168a2e22a75b20c8a,
    read by `tools/derive_domain.py`. -/
def domainEntries : Array DomainEntry := #[
  { form := "obj.sets.fin", declaration := "CasCatalogue.Foundation.Objects.fin".toName,
    version := 1, domainClass := "finite" },
  { form := "obj.sets.fin", declaration := "CasCatalogue.Foundation.Objects.fin".toName,
    version := 2, domainClass := "countable" },
  { form := "obj.sets.integers", declaration := "CasCatalogue.Foundation.Objects.integers".toName,
    version := 2, domainClass := "countable" }
]

end CasCatalogue
