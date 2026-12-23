import Lean
import LeanCategories.Catalogue
open Lean

/- Focused diagnostic: is the semantic registry present in a runtime-imported environment?
   Launcher: `lake env lean --run tools/probes/import_probe.lean`. Retained evidence, not product. -/

unsafe def main : IO Unit := do
  Lean.initSearchPath (← Lean.findSysroot)
  Lean.enableInitializersExecution
  let catalogue : Name := `LeanCategories.Catalogue
  let env ← Lean.importModules #[{ module := catalogue }] {} 0 #[] true (loadExts := true)
  let rows : Array (Nat × Nat) := env.header.moduleData.flatMap fun data =>
    data.entries.filterMap fun entry =>
      match entry.1 with
      | .str _ tail => if tail == "semanticExt" then some (data.entries.size, entry.2.size) else none
      | _ => none
  IO.println s!"raw semanticExt entries in header: {rows.foldl (fun acc r => acc + r.2) 0} in {rows.size} module(s)"
  for row in rows.toList.take 5 do
    IO.println s!"  module with {row.1} extension slots carries {row.2} semanticExt entries"
  IO.println s!"header lists {catalogue}: {env.header.moduleNames.contains catalogue}"
  let (state, _) ← (CasCatalogue.semanticState).toIO
    { fileName := "<import-probe>", fileMap := default } { env := env }
  IO.println s!"state on that env: ops={state.operations.size} cats={state.categories.size} methods={state.methods.size}"
