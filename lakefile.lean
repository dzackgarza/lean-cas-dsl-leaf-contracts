import Lake
open Lake DSL


package «cas_leaf_contracts» where
  version := v!"0.1.0"

require lean_categories from git
  "https://github.com/dzackgarza/lean-categories" @ "9411e36fc12f88821f7fba2804f69616d6590661"

@[default_target]
lean_lib CasContract where
  globs := #[.andSubmodules `CasContract]
  leanOptions := #[
    ⟨`relaxedAutoImplicit, false⟩,
    ⟨`weak.linter.mathlibStandardSet, true⟩,
    ⟨`weak.linter.style.header, false⟩,
    ⟨`maxSynthPendingDepth, (3 : Nat)⟩]

lean_lib AxiomAudit

lean_exe «cas-peer» where
  root := `peer.Driver
  supportInterpreter := true
