import CasContract.Port
import CasContract.Failure
import CasContract.Supplier

open Lean CasCatalogue CasCatalogue.Backend

private def decoded {α : Type} (result : Except String α) : IO α :=
  match result with
  | .ok value => pure value
  | .error reason => throw <| IO.userError reason

private def readDocument (path : String) : IO Json := do
  decoded <| Json.parse (← IO.FS.readFile path)

private def finishChild {cfg : IO.Process.StdioConfig} (child : IO.Process.Child cfg) : IO Unit := do
  let status ← child.wait
  unless status == 0 do
    throw <| IO.userError s!"the leaf exited with status {status}"

private def compareReply (step reply : Json) (index : Nat) : IO Unit := do
  let mut actual := reply
  if let .ok fragments := step.getObjVal? "message_contains" then
    let message ← decoded <| actual.getObjValAs? String "message"
    let fragments ← decoded <| fragments.getArr? >>= (·.mapM Json.getStr?)
    if fragments.isEmpty then
      throw <| IO.userError "message_contains must name a diagnostic fragment"
    for fragment in fragments do
      unless !fragment.isEmpty && (message.splitOn fragment).length > 1 do
        throw <| IO.userError s!"step {index}: diagnostic does not contain {repr fragment}: {message}"
    let fields ← decoded actual.getObj?
    actual := Json.mkObj (fields.toList.filter (·.1 != "message"))
  let expected ← decoded <| step.getObjVal? "reply"
  unless actual == expected do
    throw <| IO.userError s!"step {index}: expected {expected.compress}, received {actual.compress}"

private def runProtocol (scenario : Json) (command : String)
    (input output : IO.FS.Handle) : IO Json := do
  let expected ← decoded <| scenario.getObjVal? "negotiation"
  let steps ← decoded <| scenario.getObjVal? "steps" >>= Json.getArr?
  match ← negotiateV2 command input output with
  | .error error =>
    let stratum := match error.stratum with
      | .malformed => "malformed"
      | .unavailable => "unavailable"
      | other => reprStr other
    let wanted ← decoded <| expected.getObjValAs? String "stratum"
    let contains ← decoded <| expected.getObjValAs? String "contains"
    unless wanted == stratum && !contains.isEmpty &&
        (error.render.splitOn contains).length > 1 && steps.isEmpty do
      throw <| IO.userError s!"unexpected negotiation outcome: {error.render}"
    IO.eprintln s!"negotiation {stratum}: {error.render}"
    return Json.mkObj [("status", toJson "ok"), ("steps", toJson (0 : Nat)),
      ("negotiation", Json.mkObj [("stratum", toJson stratum), ("message", toJson error.render)])]
  | .ok ready =>
    unless expected == .null do
      throw <| IO.userError "the peer negotiated but the scenario expected rejection"
    for (step, index) in steps.zipIdx do
      let request ← decoded <| step.getObjVal? "request"
      IO.eprintln s!"send {request.compress}"
      writeFrame input request
      let response ← readFrame output
      let response ← match response with
        | .ok value => pure value
        | .error error => throw <| IO.userError s!"step {index}: {error.render}"
      IO.eprintln s!"receive {response.compress}"
      let status ← decoded <| response.getObjValAs? String "status"
      let computation := status == "suspended" ||
        (status == "ok" && (response.getObjVal? "value").isOk)
      let response ← if computation then do
        let (control, _) ← decoded <| splitRoutineObservations ready.routineObservations response
        pure control
      else pure response
      compareReply step response index
    return Json.mkObj [("status", toJson "ok"), ("steps", toJson steps.size),
      ("negotiation", Json.mkObj [("stratum", .null), ("message", toJson "")])]

private def runScenario (path command : String) (arguments : List String) : IO Json := do
  let scenario ← readDocument path
  let (input, child) ← (← IO.Process.spawn {
    cmd := command, args := arguments.toArray, stdin := .piped, stdout := .piped, stderr := .inherit }).takeStdin
  try
    let result ← runProtocol scenario command input child.stdout
    finishChild child
    return result
  catch error =>
    try child.kill catch _ => pure ()
    try discard child.wait catch _ => pure ()
    throw error

unsafe def main (arguments : List String) : IO UInt32 := do
  try
    let result ← match arguments with
      | ["manifest", path] => do
        let document ← readDocument path
        let manifest ← decoded (Manifest.parse document)
        let state ← runtimeState
        let ports ← decoded (publishedPorts state)
        match Manifest.admit manifest ports (publicationRoute state) with
        | .error reason =>
          IO.println <| (Json.mkObj [("status", toJson "error"), ("stratum", toJson "invalid"),
            ("message", toJson reason), ("registrations", Json.arr #[])]).compress
          return 1
        | .ok admitted =>
          let rows := admitted.map fun pair =>
            let method := pair.2.payload.method
            let functor := pair.2.payload.functor
            Json.mkObj [
              ("operation", toJson pair.1.operation), ("input", toJson pair.1.input),
              ("backend", toJson pair.1.backend), ("version", toJson pair.1.version),
              ("surface", toJson method.name), ("method", toJson method.id.raw),
              ("shape", toJson (match method.shape with
                | .object => "object" | .isoInvariant => "isoInvariant")),
              ("factoringThrough", toJson method.functor.raw),
              ("callable", toJson functor.declaration.toString),
              ("realization", toJson functor.realization.toString),
              ("domain", toJson (CategoryIdentity.encode functor.source).compress),
              ("result", toJson (CategoryIdentity.encode functor.target).compress),
              ("inputForm", toJson pair.1.input),
              ("inputDeclaration", toJson pair.2.payload.input.declaration.toString),
              ("inputCategory", toJson pair.2.payload.input.category.raw),
              ("refinedBy", toJson (match pair.2.payload.restriction with
                | some r => r.refinedBy | none => "")),
              ("refinementRoute", toJson (match pair.2.payload.restriction with
                | some r => r.route.toList | none => ([] : List String))),
              ("identification", toJson (match pair.2.payload.restriction with
                | some r => r.identification.toString | none => "")),
              ("resultLiteral", toJson (match pair.2.payload.resultLiteral with
                | some name => name.toString | none => ""))]
          pure <| Json.mkObj [("status", toJson "ok"), ("manifest", document),
            ("registrations", .arr rows)]
      | "run" :: scenario :: "--" :: command :: args => runScenario scenario command args
      | _ => throw <| IO.userError "usage: cas-peer manifest PATH | cas-peer run SCENARIO -- LEAF_COMMAND ..."
    IO.println result.compress
    return 0
  catch error =>
    IO.println <| (Json.mkObj [("status", toJson "error"), ("stratum", toJson "malformed"),
      ("message", toJson error.toString), ("registrations", Json.arr #[])]).compress
    return 1
