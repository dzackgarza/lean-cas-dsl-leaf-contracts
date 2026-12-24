module

public import CasContract.Failure
public import CasContract.Registration
public import Lean.Data.Json

@[expose] public section













































































































































































































































































































































































































































































































































































































































































































































































































































































































































open Lean

namespace CasCatalogue.Backend

                                                                                      
                                                                                        
                                                                                         
                                                                                       
                                                                                   
structure ObjectField where
  object : String
  field : String
  parameters : Array Json

def ObjectField.encode (map : ObjectField) : Json :=
  Json.mkObj [("ctor", toJson "objectField"), ("args", Json.arr #[
    toJson map.object, toJson map.field, Json.arr map.parameters])]

def ObjectField.decode (json : Json) : Except String ObjectField := do
  unless (← json.getObjValAs? String "ctor") == "objectField" do
    throw "an object field requires the objectField envelope"
  let #[object, field, parameters] ← (← json.getObjVal? "args").getArr?
    | throw "an object field requires its object id, field and ordered parameters"
  let object ← object.getStr?
  if object.isEmpty then throw "an object field has no registered object id"
  let field ← field.getStr?
  unless #["inclusion", "constants", "presentation", "inversePresentation",
      "refinement", "inverseRefinement"].contains field do
    throw "an object field requires a published map field selector"
  return { object, field, parameters := ← parameters.getArr? }

                                                                                  
                                                                                     
structure MorphismEndpoint where
  callable : Json
  source : Bool

def MorphismEndpoint.encode (endpoint : MorphismEndpoint) : Json :=
  Json.mkObj [("ctor", toJson "morphismEndpoint"),
    ("args", Json.arr
      #[endpoint.callable, toJson (if endpoint.source then "source" else "target")])]

def MorphismEndpoint.decode (json : Json) : Except String MorphismEndpoint := do
  unless (← json.getObjValAs? String "ctor") == "morphismEndpoint" do
    throw "a declared endpoint requires the morphismEndpoint envelope"
  let #[callable, selector] ← (← json.getObjVal? "args").getArr?
    | throw "a declared endpoint requires its complete callable and endpoint selector"
  let selector ← selector.getStr?
  unless selector == "source" || selector == "target" do
    throw "a declared endpoint selector must be source or target"
  return { callable, source := selector == "source" }

                                                                                     
                                                                                     
                                                                       
structure TypedMap where
  source : Json
  target : Json
  callable : Json

def TypedMap.encode (map : TypedMap) : Json :=
  Json.mkObj [("ctor", toJson "typedMap"),
    ("args", Json.arr #[map.source, map.target, map.callable])]

def TypedMap.decode (json : Json) : Except String TypedMap := do
  unless (← json.getObjValAs? String "ctor") == "typedMap" do
    throw "a computational map requires the typedMap envelope"
  let args ← (← json.getObjVal? "args").getArr?
  let #[source, target, callable] := args
    | throw "a computational map requires its complete source, target and callable"
  return { source, target, callable }

                                                                                 
                                                                                 
                                                                      
structure LiftImages where
  sourceImage? : Option Json := none
  comparisonImage? : Option Json := none

def LiftImages.fields (images : LiftImages) : List (String × Json) :=
  (images.sourceImage?.toList.map fun data => ("sourceImage", data)) ++
    (images.comparisonImage?.toList.map fun data => ("comparisonImage", data))

                                                                              
                                                                        
def LiftImages.decode (json : Json) (outputCount : Nat) : Except String LiftImages := do
  let sourceImage? := (json.getObjVal? "sourceImage").toOption
  let comparisonImage? := (json.getObjVal? "comparisonImage").toOption
  if sourceImage? == some Json.null || comparisonImage? == some Json.null then
    throw "lift image metadata must contain data rather than null"
  if sourceImage?.isNone && comparisonImage?.isSome then
    throw "a comparison image requires the actual selected source image"
  if sourceImage?.isSome then
    if outputCount < 2 && comparisonImage?.isSome then
      throw "a comparison image is unavailable before the forward stage"
    if outputCount >= 3 && comparisonImage?.isNone then
      throw "the comparison image is required after the forward result"
  return { sourceImage?, comparisonImage? }

                                                                                
                                                                                     
structure LiftInput extends LiftImages where
  originalArrow : Bool
  lift : String
  action : Json
  source : Json
  base : Json
  outputs : Array Json
                                                                               
  parameters : Array Json := #[]

def LiftInput.encode (input : LiftInput) : Json :=
  Json.mkObj ([("ctor", toJson (if input.originalArrow then "liftInput" else "monoLiftInput")),
    ("parameters", Json.arr input.parameters),
    ("args", Json.arr #[toJson input.lift, input.action, input.source, input.base,
      Json.arr input.outputs])] ++ input.toLiftImages.fields)

                                                                              
                                                       
def LiftInput.decode (json : Json) (operation : String) : Except String LiftInput := do
  let tag ← json.getObjValAs? String "ctor"
  unless tag == "liftInput" || tag == "monoLiftInput" do
    throw "a lift request requires its declared complete source context"
  let #[identity, action, source, base, earlier] ← (← json.getObjVal? "args").getArr?
    | throw "a lift request requires id, action, source, base and preceding outputs"
  let lift ← identity.getStr?
  if lift.isEmpty then throw "a lift request requires its exact registered id"
  let outputs ← earlier.getArr?
  let order := #["obj", "hom", "forward", "backward"]
  let some index := order.findIdx? (fun field => operation == lift ++ "#" ++ field)
    | throw "the dispatched operation differs from the selected lift field"
  unless outputs.size == index do
    throw "the lift request omits or changes the actual preceding output prefix"
  let images ← LiftImages.decode json outputs.size
  let baseTag ← base.getObjValAs? String "ctor"
  unless (baseTag == "arrow" || baseTag == "subobject") &&
      (← base.getObjVal? "args" >>= Json.getArr?).size == 3 do
    throw "the lift request requires its complete base subobject"
  if tag == "liftInput" then
    unless (← source.getObjValAs? String "ctor") == "arrow" &&
        (← source.getObjVal? "args" >>= Json.getArr?).size == 3 do
      throw "the prescribed lift requires its complete original source Arrow"
    if let some image := images.sourceImage? then
      unless (← image.getObjValAs? String "ctor") == "arrow" &&
          (← image.getObjVal? "args" >>= Json.getArr?).size == 3 do
        throw "the prescribed source image requires its complete transported Arrow"
  let parameters ← match json.getObjVal? "parameters" with
    | .ok data => data.getArr?
    | .error _ =>
        if tag == "liftInput" then pure #[]
        else throw "an explicit lift request requires its ordered selection parameters"
  return { images with
    originalArrow := tag == "liftInput"
    lift, action, source, base, outputs, parameters }

                                                                              
                                                                                 
structure LiftFactorInput extends LiftImages where
  lift : String
  action : Json
  source : Json
  base : Json
  outputs : Array Json
  baseMap : TypedMap
  cone : TypedMap
                                                                                    
  parameters : Array Json := #[]

def LiftFactorInput.encode (input : LiftFactorInput) : Json :=
  Json.mkObj ([("ctor", toJson "liftFactorInput"), ("parameters", Json.arr input.parameters),
    ("args", Json.arr #[
    toJson input.lift, input.action, input.source, input.base, Json.arr input.outputs,
    input.baseMap.encode, input.cone.encode])] ++ input.toLiftImages.fields)

def LiftFactorInput.decode (json : Json) (operation : String) : Except String LiftFactorInput := do
  unless (← json.getObjValAs? String "ctor") == "liftFactorInput" do
    throw "a factor request requires its complete selected lift context"
  let #[identity, action, source, base, earlier, baseMap, cone] ←
      (← json.getObjVal? "args").getArr?
    | throw "a factor request requires seven ordered fields"
  let lift ← identity.getStr?
  unless !lift.isEmpty && operation == lift ++ "#factor" do
    throw "the dispatched factor differs from the selected lift"
  let outputs ← earlier.getArr?
  unless outputs.size == 4 do
    throw "a factor request requires exactly the four existing lift outputs"
  let images ← LiftImages.decode json outputs.size
  for output in outputs.extract 1 4 do discard <| TypedMap.decode output
  let baseTag ← base.getObjValAs? String "ctor"
  unless (baseTag == "arrow" || baseTag == "subobject") &&
      (← base.getObjVal? "args" >>= Json.getArr?).size == 3 do
    throw "a factor request requires its complete base subobject"
  return { images with
    lift
    action
    source
    base
    outputs
    parameters := (← (← json.getObjVal? "parameters").getArr?)
    baseMap := (← TypedMap.decode baseMap)
    cone := (← TypedMap.decode cone) }

                                                                            
                                                                                   
                                                                         
structure CartesianMap where
  reindex : String
  parameters : Array Json
  receiver : Json

def CartesianMap.encode (map : CartesianMap) : Json :=
  Json.mkObj [("ctor", toJson "cartesianMap"), ("args", Json.arr #[
    toJson map.reindex, Json.arr map.parameters, map.receiver])]

def CartesianMap.decode (json : Json) : Except String CartesianMap := do
  unless (← json.getObjValAs? String "ctor") == "cartesianMap" do
    throw "a cartesian arrow requires the cartesianMap envelope"
  let #[reindex, parameters, receiver] ← (← json.getObjVal? "args").getArr?
    | throw "a cartesian arrow requires its reindex action, ordered parameters and receiver"
  let reindex ← reindex.getStr?
  if reindex.isEmpty then throw "a cartesian arrow has no registered reindex action"
  return { reindex, parameters := ← parameters.getArr?, receiver }

def CartesianMap.address (map : CartesianMap) : String := map.reindex ++ "#cartesian"

                                                                           
                                                                                      
                                                                                             
structure ConstructionField where
  limit : String
  diagram : Json
  construction : Json
  index : Nat

def ConstructionField.encode (field : ConstructionField) : Json :=
  Json.mkObj [("ctor", toJson "constructionField"), ("args", Json.arr #[
    toJson field.limit, field.diagram, field.construction, toJson field.index])]

def ConstructionField.decode (json : Json) : Except String ConstructionField := do
  unless (← json.getObjValAs? String "ctor") == "constructionField" do
    throw "a construction data field requires the constructionField envelope"
  let #[limit, diagram, construction, index] ← (← json.getObjVal? "args").getArr?
    | throw "a construction data field requires its limit, diagram, complete packet and port index"
  let limit ← limit.getStr?
  if limit.isEmpty then throw "a construction data field has no registered limit id"
  return { limit, diagram, construction, index := ← index.getNat? }

                                                                                      
                                                                                       
                                                                             
structure CategoryParameter where
  category : String
  parameters : Array Json

def CategoryParameter.encode (parameter : CategoryParameter) : Json :=
  Json.mkObj [("ctor", toJson "category"), ("args", Json.arr #[
    toJson parameter.category, Json.arr parameter.parameters])]

def CategoryParameter.decode (json : Json) : Except String CategoryParameter := do
  unless (← json.getObjValAs? String "ctor") == "category" do
    throw "a selected category requires the category envelope"
  let #[category, parameters] ← (← json.getObjVal? "args").getArr?
    | throw "a selected category requires its registered id and ordered parameters"
  let category ← category.getStr?
  if category.isEmpty then throw "a selected category has no registered id"
  return { category, parameters := ← parameters.getArr? }

                                                                                        
                                                                                      
                                                                                           
structure ConstructedCategory where
  constructor : String
  arguments : Array Json

def ConstructedCategory.encode (category : ConstructedCategory) : Json :=
  Json.mkObj [("ctor", toJson "constructedCategory"), ("args", Json.arr #[
    toJson category.constructor, Json.arr category.arguments])]

def ConstructedCategory.decode (json : Json) : Except String ConstructedCategory := do
  unless (← json.getObjValAs? String "ctor") == "constructedCategory" do
    throw "a constructed category requires the constructedCategory envelope"
  let #[constructor, arguments] ← (← json.getObjVal? "args").getArr?
    | throw "a constructed category requires its registered constructor and ordered arguments"
  let constructor ← constructor.getStr?
  if constructor.isEmpty then throw "a constructed category has no registered constructor id"
  return { constructor, arguments := ← arguments.getArr? }

                                                                                 
                                                                               
                                                                                 
structure StructuredProjectionAction where
  category : Json
  field : String

def StructuredProjectionAction.encode (action : StructuredProjectionAction) : Json :=
  Json.mkObj [("ctor", toJson "structuredProjectionAction"), ("args", Json.arr #[
    action.category, toJson action.field])]

def StructuredProjectionAction.decode (json : Json) : Except String StructuredProjectionAction := do
  unless (← json.getObjValAs? String "ctor") == "structuredProjectionAction" do
    throw "a structured projection action requires the structuredProjectionAction envelope"
  let #[category, field] ← (← json.getObjVal? "args").getArr?
    | throw "a structured projection action requires its complete category and field"
  discard <| ConstructedCategory.decode category
  let field ← field.getStr?
  unless #["source", "target", "inclusion"].contains field do
    throw "a structured projection action requires source, target or inclusion"
  return { category, field }

                                                                                   
                                                                                     
                                                                    
structure FunctorParameter where
  functor : String
  parameters : Array Json

def FunctorParameter.encode (parameter : FunctorParameter) : Json :=
  Json.mkObj [("ctor", toJson "functor"), ("args", Json.arr #[
    toJson parameter.functor, Json.arr parameter.parameters])]

def FunctorParameter.decode (json : Json) : Except String FunctorParameter := do
  unless (← json.getObjValAs? String "ctor") == "functor" do
    throw "a selected functor requires the functor envelope"
  let #[functor, parameters] ← (← json.getObjVal? "args").getArr?
    | throw "a selected functor requires its registered id and ordered parameters"
  let functor ← functor.getStr?
  if functor.isEmpty then throw "a selected functor has no registered id"
  return { functor, parameters := ← parameters.getArr? }

                                                                                
                                                                                    
                                                                                      
structure CellComponent where
  cell : String
  parameters : Array Json
  receiver : Json
  inverse : Bool

def CellComponent.encode (component : CellComponent) : Json :=
  Json.mkObj [("ctor", toJson "cellComponent"), ("args", Json.arr #[
    toJson component.cell, Json.arr component.parameters, component.receiver,
    toJson component.inverse])]

def CellComponent.decode (json : Json) : Except String CellComponent := do
  unless (← json.getObjValAs? String "ctor") == "cellComponent" do
    throw "a natural component requires the cellComponent envelope"
  let #[cell, parameters, receiver, inverse] ← (← json.getObjVal? "args").getArr?
    | throw "a natural component requires its id, parameters, receiver and direction"
  let cell ← cell.getStr?
  if cell.isEmpty then throw "a natural component has no registered cell id"
  return { cell, parameters := ← parameters.getArr?, receiver, inverse := ← inverse.getBool? }

                                                                                   
                                                                                    
structure ConstructedCellComponent where
  constructors : Array String
  component : CellComponent

def ConstructedCellComponent.address (value : ConstructedCellComponent) : String :=
  if value.constructors.isEmpty then value.component.cell ++ "#component"
  else "component:" ++ (Json.arr #[toJson value.component.cell, toJson value.constructors]).compress

def ConstructedCellComponent.encode (value : ConstructedCellComponent) : Json :=
  if value.constructors.isEmpty then value.component.encode
  else Json.mkObj [("ctor", toJson "constructedCellComponent"),
    ("args", Json.arr #[toJson value.constructors, value.component.encode])]

def ConstructedCellComponent.decode (json : Json) : Except String ConstructedCellComponent := do
  unless (← json.getObjValAs? String "ctor") == "constructedCellComponent" do
    throw "an induced component requires the constructedCellComponent envelope"
  let #[constructors, component] ← (← json.getObjVal? "args").getArr?
    | throw "an induced component requires its constructor path and complete component"
  let constructors ← (← constructors.getArr?).mapM Json.getStr?
  if constructors.isEmpty || constructors.any String.isEmpty then
    throw "an induced component requires a nonempty path of registered constructor ids"
  return { constructors, component := ← CellComponent.decode component }

                                                                                
                                                                                      
structure CoreObject where
  receiver : Json

def CoreObject.encode (object : CoreObject) : Json :=
  Json.mkObj [("ctor", toJson "coreObject"), ("args", Json.arr #[object.receiver])]

def CoreObject.decode (json : Json) : Except String CoreObject := do
  unless (← json.getObjValAs? String "ctor") == "coreObject" do
    throw "a core object requires the coreObject envelope"
  let #[receiver] ← (← json.getObjVal? "args").getArr?
    | throw "a core object requires one complete receiver"
  return { receiver }

                                                                                
                                                                                    
                                                              
structure CoreIso where
  source : Json
  target : Json
  forward : Json
  backward : Json

def CoreIso.encode (comparison : CoreIso) : Json :=
  Json.mkObj [("ctor", toJson "coreIso"), ("args", Json.arr #[
    comparison.source, comparison.target, comparison.forward, comparison.backward])]

def CoreIso.decode (json : Json) : Except String CoreIso := do
  unless (← json.getObjValAs? String "ctor") == "coreIso" do
    throw "a core comparison requires the coreIso envelope"
  let #[source, target, forward, backward] ← (← json.getObjVal? "args").getArr?
    | throw "a core comparison requires both complete endpoints and both directions"
  return { source, target, forward, backward }

                                                                             
                                                                                 
                                                                                       
                                                                                 
                                                                           
structure ConstructionInvocation where
  construction : String
  parameters : Array Json
  receiver : Json

def ConstructionInvocation.encode (request : ConstructionInvocation) : Json :=
  Json.mkObj [("ctor", toJson request.construction),
    ("args", Json.arr request.parameters), ("receiver", request.receiver)]

                                                                              
                                                                                      
def ConstructionInvocation.decode (construction : String) (json : Json) :
    Except String ConstructionInvocation := do
  if construction.isEmpty then throw "a construction invocation has no registered id"
  unless (← json.getObjValAs? String "ctor") == construction do
    throw "the construction invocation differs from the dispatched operation"
  let parameters ← (← json.getObjVal? "args").getArr?
  let receiver ← json.getObjVal? "receiver"
  return { construction, parameters, receiver }

                                                                                 
                                                                    
partial def checkActionIdentity (identity : Json) : Except String Unit := do
  let fields ← identity.getObj?
  match fields.toList with
  | [("functor", .str id)] | [("classifierForget", .str id)] =>
      if id.isEmpty then throw "an action identity has an empty registered id"
  | [("constructorMap", .arr #[.str id, inner])] =>
      if id.isEmpty then throw "an action identity has an empty constructor id"
      checkActionIdentity inner
  | _ => throw "an action identity requires one complete published edge descriptor"

                                                                                 
                                                                              
def actionAddress (identity : Json) : Except String String := do
  checkActionIdentity identity
  if (identity.getObjVal? "functor").isOk then
    throw "a bare registered functor uses its own published operation address"
  return "action:" ++ identity.compress

def actionIdentity (address : String) : Except String Json := do
  unless address.startsWith "action:" do throw "a derived action requires its action address"
  let identity ← Json.parse (address.drop 7).toString
  unless (← actionAddress identity) == address do
    throw "a derived action address must use its canonical compact identity"
  return identity

                                                                               
                                                                          
partial def descriptorActionIdentity (descriptor : Json) : Except String Json := do
  let id ← descriptor.getObjValAs? String "ctor"
  let parameters ← (← descriptor.getObjVal? "args").getArr?
  if id == "classifierForget" then
    let #[.str classifier, .arr _] := parameters
      | throw "classifier forgetting requires its id and ordered actual parameters"
    if classifier.isEmpty then throw "classifier forgetting has an empty registered id"
    return Json.mkObj [("classifierForget", toJson classifier)]
  if id == "constructorMap" then
    let #[.str constructor, inner] := parameters
      | throw "a constructor action requires its constructor and complete inner action"
    if constructor.isEmpty then throw "a constructor action has an empty registered id"
    return Json.mkObj [("constructorMap", Json.arr #[toJson constructor,
      ← descriptorActionIdentity inner])]
  if id.isEmpty then throw "a functor action has an empty registered id"
  return Json.mkObj [("functor", toJson id)]

                                                                            
                                                                                  
                                                                                       
                                                                               
                                                                                     
                                                                               
def ConstructionInvocation.decodeMethod (methodId functorId : String) (json : Json) :
    Except String ConstructionInvocation := do
  if functorId.isEmpty then throw "a method invocation has no selected functor id"
  let request ← ConstructionInvocation.decode methodId json
  let some finalAction := request.parameters.back?
    | throw "a method invocation requires its final complete functor descriptor"
  for descriptor in request.parameters do
    discard <| descriptorActionIdentity descriptor
  unless (← descriptorActionIdentity finalAction) == Json.mkObj [("functor", toJson functorId)] do
    throw "the method invocation differs from its selected registered functor"
  return request

                                                                                  
                                                   
def ConstructionInvocation.decodeAction (address : String) (json : Json) :
    Except String ConstructionInvocation := do
  let identity ← actionIdentity address
  let request ← ConstructionInvocation.decode address json
  let #[action] := request.parameters
    | throw "a derived object action requires its one complete action descriptor"
  unless (← descriptorActionIdentity action) == identity do
    throw "the complete action descriptor differs from the registered address"
  return request

                                                                                           
                                                                                               
structure AdmittedPoint where
  object : String
  parameters : Array Json
  domain : Json
  source : Json
  target : Json
  argument : Json

def AdmittedPoint.encode (point : AdmittedPoint) : Json :=
  Json.mkObj [("ctor", toJson "admittedPoint"), ("args", Json.arr #[
    toJson point.object, Json.arr point.parameters, point.domain, point.source,
    point.target, point.argument])]

def AdmittedPoint.decode (json : Json) : Except String AdmittedPoint := do
  unless (← json.getObjValAs? String "ctor") == "admittedPoint" do
    throw "an admitted point requires its declared envelope"
  let args ← (← json.getObjVal? "args").getArr?
  let #[object, parameters, domain, source, target, argument] := args
    | throw "an admitted point requires all six ordered fields"
  let object ← object.getStr?
  if object.isEmpty then throw "an admitted point has no published object id"
  let parameters ← parameters.getArr?
  return { object, parameters, domain, source, target, argument }

                                                                                       
                                                                                     
                                                                                        
structure ConstrainedPoint where
  constructor : String
  domain : Json
                                                                    
  source : Json
  target : Json
  argument : Json

def ConstrainedPoint.encode (point : ConstrainedPoint) : Json :=
  Json.mkObj [("ctor", toJson "constrainedPoint"), ("args", Json.arr #[
    toJson point.constructor, point.domain, point.source, point.target, point.argument])]

                                                                                     
                                                                                    
def ConstrainedPoint.decode (json : Json) : Except String ConstrainedPoint := do
  unless (← json.getObjValAs? String "ctor") == "constrainedPoint" do
    throw "a constrained point requires the constrainedPoint envelope"
  let #[constructor, domain, source, target, argument] ← (← json.getObjVal? "args").getArr?
    | throw "a constrained point requires all five ordered fields"
  let constructor ← constructor.getStr?
  if constructor.isEmpty then throw "a constrained point has no actual constructor name"
  return { constructor, domain, source, target, argument }

                                                                                           
                                                                                    
structure PointInvocation where
  operation : String
  parameters : Array Json
  arrow : Json
  domain : Json
  source : Json
  target : Json
  argument : Json

                                                                                       
                                                                                     
def PointInvocation.encode (request : PointInvocation) : Json :=
  Json.mkObj [("ctor", toJson "apply"), ("args", Json.arr #[
    toJson request.operation, Json.arr request.parameters, request.arrow,
    request.domain, request.source, request.target, request.argument])]

                                                                                         
                                                                                      
def PointInvocation.decode (json : Json) : Except String PointInvocation := do
  unless (← json.getObjValAs? String "ctor") == "apply" do
    throw "a point invocation requires the apply envelope"
  let args ← (← json.getObjVal? "args").getArr?
  let #[operation, parameters, arrow, domain, source, target, argument] := args
    | throw "a point invocation requires all seven ordered fields"
  let operation ← operation.getStr?
  if operation.isEmpty then throw "a point invocation has no released operation id"
  let parameters ← parameters.getArr?
  return { operation, parameters, arrow, domain, source, target, argument }

                                                                                    
                                                                                                
def PointInvocation.returnedMap? (request : PointInvocation) : Except String Bool := do
  unless (request.arrow.getObjValAs? String "ctor").toOption == some "typedMap" do
    return false
  let actual ← TypedMap.decode request.arrow
  unless actual.source == request.source && actual.target == request.target do
    throw "the retained callable changed its complete invocation endpoints"
  return true

                                                                                   
                                                                                     
                                                                                   
                                                                                       
def PointInvocation.decodeFunctorMap (functorId : String) (json : Json) :
    Except String PointInvocation := do
  if functorId.isEmpty then throw "a functor map invocation has no registered id"
  let request ← PointInvocation.decode json
  unless request.operation == functorId ++ "#map" do
    throw "the functor map invocation differs from the dispatched operation"
  if ← request.returnedMap? then return request
  unless (← request.arrow.getObjValAs? String "ctor") == "map" do
    throw "a functor map invocation requires its selected map action"
  let #[action, arrow] ← (← request.arrow.getObjVal? "args").getArr?
    | throw "a functor map action requires its selected functor and complete source arrow"
  unless (← action.getObjValAs? String "ctor") == functorId do
    throw "the functor map action differs from the dispatched functor"
  let parameters ← (← action.getObjVal? "args").getArr?
  unless parameters == request.parameters do
    throw "the functor map action changed its ordered invocation parameters"
  discard <| TypedMap.decode arrow
  return request

                                                                                       
                                                                                              
def PointInvocation.decodeActionMap (address : String) (json : Json) :
    Except String PointInvocation := do
  let identity ← actionIdentity address
  let request ← PointInvocation.decode json
  unless request.operation == address ++ "#map" do
    throw "the derived map invocation differs from the dispatched operation"
  let #[selected] := request.parameters
    | throw "the derived map invocation requires its one complete selected action"
  unless (← descriptorActionIdentity selected) == identity do
    throw "the complete action descriptor differs from the registered address"
  if ← request.returnedMap? then return request
  unless (← request.arrow.getObjValAs? String "ctor") == "map" do
    throw "a derived map invocation requires its selected map action"
  let #[action, arrow] ← (← request.arrow.getObjVal? "args").getArr?
    | throw "a derived map action requires its complete action and source arrow"
  unless request.parameters == #[action] do
    throw "the derived map action changed its complete invocation descriptor"
  unless (← descriptorActionIdentity action) == identity do
    throw "the complete action descriptor differs from the registered address"
  discard <| TypedMap.decode arrow
  return request

                                                                                       
                                                                                   
                                                                         
structure PresentationInvocation where
  parameters : Array Json
  inverse : Bool
  source : Json
  target : Json
  argument : Json

def PresentationInvocation.encode (request : PresentationInvocation) : Json :=
  Json.mkObj [("ctor", toJson "presentationApply"), ("args", Json.arr #[
    Json.arr request.parameters, toJson request.inverse, request.source,
    request.target, request.argument])]

                                                                                 
                                                                                
def PresentationInvocation.decode (json : Json) : Except String PresentationInvocation := do
  unless (← json.getObjValAs? String "ctor") == "presentationApply" do
    throw "a comparison invocation requires the presentationApply envelope"
  let args ← (← json.getObjVal? "args").getArr?
  let #[parameters, inverse, source, target, argument] := args
    | throw "a comparison invocation requires all five ordered fields"
  let parameters ← parameters.getArr?
  let inverse ← inverse.getBool?
  return { parameters, inverse, source, target, argument }

                                                                                          
                                                                                           
                                                                                              
inductive ComputationalValue where
  | inline (data : Json)
  | opaque (token : String)

def ComputationalValue.encode : ComputationalValue → Json
  | .inline data => Json.mkObj [("ctor", toJson "valueData"), ("args", Json.arr #[data])]
  | .opaque token => Json.mkObj [("ctor", toJson "opaqueData"),
      ("args", Json.arr #[toJson token])]

                                                                                       
                                                                                          
                                                                                           
def ComputationalValue.decode (json : Json) : Except String ComputationalValue := do
  let tag ← json.getObjValAs? String "ctor"
  let args ← (← json.getObjVal? "args").getArr?
  let #[data] := args | throw "a computational value requires exactly one data field"
  match tag with
  | "valueData" => return .inline data
  | "opaqueData" =>
      let token ← data.getStr?
      if token.isEmpty then throw "an opaque computational value has no token"
      return .opaque token
  | _ => throw "the reply has no declared computational value envelope"

                                                                                  
                                                                                 
def checkServiceFields (names : Array String) (json : Json) : Except String Unit :=
  Manifest.checkFields names json

                                                                                      
                                                                                                
structure CreatedCone where
  lift : String
  diagram : Json
  targetCone : Json

def CreatedCone.encode (created : CreatedCone) : Json :=
  Json.mkObj [("ctor", toJson "createdCone"),
    ("args", Json.arr #[toJson created.lift, created.diagram, created.targetCone])]

def CreatedCone.decode (json : Json) : Except String CreatedCone := do
  checkServiceFields #["ctor", "args"] json
  unless (← json.getObjValAs? String "ctor") == "createdCone" do
    throw "a created cone requires the createdCone envelope"
  let #[lift, diagram, targetCone] ← (← json.getObjVal? "args").getArr?
    | throw "a created cone requires its selected lift, source diagram and complete target cone"
  let lift ← lift.getStr?
  if lift.isEmpty then throw "a created cone has no selected lift identity"
  return ⟨lift, diagram, targetCone⟩

                                                                           
                                                                               
def checkRoutineObservations (json : Json) : Except String (Array Json) := do
  let sha := fun (value : Json) => do
    let digest ← value.getStr?
    unless digest.length == 64 && digest.toList.all
        (fun char => char.isDigit || ('a' ≤ char && char ≤ 'f')) do
      throw "a routine observation has an invalid SHA-256"
  let routines ← json.getArr?
  for routine in routines do
    checkServiceFields #["role", "module", "qualified_name", "code_sha256",
      "source", "documentation"] routine
    unless #["entrypoint", "delegated"].contains (← routine.getObjValAs? String "role") do
      throw "a routine observation has an unknown role"
    for name in #["module", "qualified_name"] do
      unless !(← routine.getObjValAs? String name).isEmpty do
        throw "a routine observation has an empty identity"
    let code ← routine.getObjVal? "code_sha256"
    if code != .null then sha code
    let source ← routine.getObjVal? "source"
    if source != .null then
      checkServiceFields #["path", "first_line", "sha256", "text"] source
      unless !(← source.getObjValAs? String "path").isEmpty &&
          (← source.getObjValAs? Nat "first_line") > 0 &&
          !(← source.getObjValAs? String "text").isEmpty do
        throw "a routine observation has an incomplete source reference"
      sha (← source.getObjVal? "sha256")
    let documentation ← routine.getObjVal? "documentation"
    if documentation != .null then discard <| documentation.getStr?
  return routines

                                                                            
                                                                               
def splitRoutineObservations (enabled : Bool) (frame : Json) :
    Except String (Json × Array Json) := do
  if !enabled then return (frame, #[])
  let routines ← checkRoutineObservations (← frame.getObjVal? "routines")
  let fields ← frame.getObj?
  return (Json.mkObj (fields.toList.filter (·.1 != "routines")), routines)

                                                                                     
def resultRef (index : Nat) : Json :=
  Json.mkObj [("ctor", toJson "resultRef"), ("args", Json.arr #[toJson index])]

                                                                                     
def resultRefIndex? (json : Json) : Except String (Option Nat) := do
  if (json.getObjValAs? String "ctor").toOption != some "resultRef" then return none
  checkServiceFields #["ctor", "args"] json
  let #[index] ← (← json.getObjVal? "args").getArr?
    | throw "a result reference requires exactly one node index"
  return some (← index.getNat?)

                                                                           
                                                                            
inductive InputPathStep where
  | field (name : String)
  | index (position : Nat)
  deriving BEq, Inhabited, Repr

def inputRef (path : Array InputPathStep) : Json :=
  Json.mkObj [("ctor", toJson "inputRef"), ("args", Json.arr #[Json.arr
    (path.map fun step => match step with
      | .field name => toJson name
      | .index position => toJson position)])]

                                                                          
                                                                     
def inputRefPath? (json : Json) : Except String (Option (Array InputPathStep)) := do
  if (json.getObjValAs? String "ctor").toOption != some "inputRef" then return none
  checkServiceFields #["ctor", "args"] json
  let #[path] ← (← json.getObjVal? "args").getArr?
    | throw "an input reference requires exactly one request path"
  let path ← (← path.getArr?).mapM fun step => do
    if let .str name := step then return InputPathStep.field name
    return InputPathStep.index (← step.getNat?)
  return some path

                                                                                  
                                                                                    
partial def validateResultRefs (bound : Nat) (json : Json) : Except String Unit := do
  if (json.getObjValAs? String "ctor").toOption == some "deferredData" then
    throw "a deferred computation is a service reply, not a template data constructor"
  if let some index ← resultRefIndex? json then
    unless index < bound do throw "a result reference is self, forward or outside its program"
    return
  if (← inputRefPath? json).isSome then return
  match json with
  | .arr values => for value in values do validateResultRefs bound value
  | .obj fields => for (_, value) in fields.toList do validateResultRefs bound value
  | _ => pure ()

                                                                              
                                                                                        
structure DeferredCall where
  operation : String
  input : String
  arguments : Json

def DeferredCall.encode (call : DeferredCall) : Json :=
  Json.mkObj [("op", toJson call.operation), ("input", toJson call.input),
    ("args", call.arguments)]

def DeferredCall.decode (json : Json) : Except String DeferredCall := do
  checkServiceFields #["op", "input", "args"] json
  let operation ← json.getObjValAs? String "op"
  let input ← json.getObjValAs? String "input"
  if operation.isEmpty || input.isEmpty then
    throw "a deferred call requires its published operation and input addresses"
  return { operation, input, arguments := ← json.getObjVal? "args" }

                                                                                  
                                                                                      
structure DeferredData where
  calls : Array DeferredCall
  result : Json

def DeferredData.encode (program : DeferredData) : Json :=
  Json.mkObj [("ctor", toJson "deferredData"), ("args", Json.arr #[
    Json.arr (program.calls.map DeferredCall.encode), program.result])]

                                                                                
                                                                                        
def DeferredData.decode (json : Json) : Except String DeferredData := do
  checkServiceFields #["ctor", "args"] json
  unless (← json.getObjValAs? String "ctor") == "deferredData" do
    throw "a deferred computation requires the deferredData envelope"
  let #[calls, result] ← (← json.getObjVal? "args").getArr?
    | throw "a deferred computation requires its ordered calls and final result template"
  let calls ← (← calls.getArr?).mapM DeferredCall.decode
  for (call, index) in calls.zipIdx do
    validateResultRefs index call.arguments
  validateResultRefs calls.size result
  return { calls, result }

                                 
inductive PortError
                                                      
  | unavailable (backend reason : String)
                                                                                   
  | disconnected (message : String)
                                        
  | protocol (message : String)
                                                     
  | backend (kind message : String)
                                                                                     
  | unsupported (operation : String)
  deriving Repr, Inhabited

                                                                                          
                                                            
def PortError.stratum : PortError → Stratum
  | .unavailable .. | .disconnected .. | .backend .. => .unavailable
  | .protocol _ => .malformed
  | .unsupported _ => .noImplementation

def PortError.render : PortError → String
  | .unavailable b r => s!"{b} is unavailable: {r}"
  | .disconnected message => s!"backend connection lost: {message}"
  | .protocol m => s!"protocol error: {m}"
  | .backend k m => s!"backend error ({k}): {m}"
  | .unsupported operation => s!"the backend has no implementation of {operation}"

abbrev Stdio : IO.Process.StdioConfig := { stdin := .piped, stdout := .piped, stderr := .inherit }

def writeFrame (h : IO.FS.Handle) (j : Json) : IO Unit := do
  let bytes := j.compress.toUTF8
  h.putStr s!"{bytes.size}\n"
  h.write bytes
  h.flush

partial def readExact (h : IO.FS.Handle) (n : Nat) (acc : ByteArray) :
    IO (Option ByteArray) := do
  if acc.size ≥ n then return some acc
  let chunk ← h.read (USize.ofNat (n - acc.size))
  if chunk.size == 0 then return none
  readExact h n (acc ++ chunk)

def readFrame (h : IO.FS.Handle) : IO (Except PortError Json) := do
  try
    let line ← h.getLine
    if line.isEmpty then return .error (.disconnected "EOF before a reply frame")
    unless line.endsWith "\n" do
      return .error (.disconnected "EOF inside the reply frame length")
    let header := line.dropEnd 1 |>.toString
    unless !header.isEmpty && header.toList.all Char.isDigit do
      return .error (.protocol s!"bad frame length {repr line}")
    let some n := header.toNat?
      | return .error (.protocol s!"bad frame length {repr line}")
    let some bytes ← readExact h n .empty
      | return .error (.disconnected s!"EOF mid-frame (wanted {n} bytes)")
    let some payload := String.fromUTF8? bytes | return .error (.protocol "frame is not UTF-8")
    return (Json.parse payload).mapError fun e => .protocol s!"bad JSON frame: {e}"
  catch e => return .error (.disconnected s!"cannot read from the program: {e}")

def field (j : Json) (k : String) : Except PortError Json :=
  (j.getObjVal? k).mapError fun _ => .protocol s!"field '{k}' missing in {j.compress}"

def str (j : Json) (k : String) : Except PortError String := do
  (← field j k).getStr?.mapError fun _ => .protocol s!"field '{k}' is not a string"

private def checkV2Contract (operation : String) (json : Json) : Except PortError Unit := do
  let op ← str json "op"
  let protocol ← (← field json "protocol").getNat?.mapError fun _ =>
    .protocol "field 'protocol' is not a natural number"
  let contract ← str json "contract"
  unless op == operation && protocol == 2 && contract == "cas-computation/2" do
    throw (.unavailable ""
      "incompatible_protocol: negotiation does not name protocol cas-computation/2")

                                                                                       
structure ReadyV2 where
  private mk ::
  backend : String
  backendVersion : String
  routineObservations : Bool

                                                                                     
                                                                                         
opaque ReadyV2.decode (json : Json) : Except PortError ReadyV2 := do
  (checkServiceFields
      #["op", "protocol", "contract", "features", "backend", "backend_version"] json)
    |>.mapError PortError.protocol
  checkV2Contract "ready" json
  let features ← ((← field json "features").getArr? >>= (·.mapM Json.getStr?))
    |>.mapError PortError.protocol
  let backend ← str json "backend"
  let backendVersion ← str json "backend_version"
  unless #["scoped-values/2", "deferred/2", "suspend-resume/2", "export-capture-frames/2"].all
      features.contains do
    throw (.unavailable backend
      "incompatible_protocol: announcement lacks a required protocol-v2 feature")
  return ⟨backend, backendVersion, features.contains "routine-observations/1"⟩

def helloV2 : Json := Json.mkObj [
  ("op", .str "hello"), ("protocol", toJson (2 : Nat)), ("contract", .str "cas-computation/2")]

def helloV2Ack : Json := Json.mkObj [
  ("op", .str "hello"), ("status", .str "ok"),
  ("protocol", toJson (2 : Nat)), ("contract", .str "cas-computation/2")]

opaque checkHelloV2 (json : Json) : Except PortError Unit := do
  (checkServiceFields #["op", "protocol", "contract"] json).mapError PortError.protocol
  checkV2Contract "hello" json

opaque checkHelloV2Ack (json : Json) : Except PortError Unit := do
  (checkServiceFields #["op", "status", "protocol", "contract"] json).mapError PortError.protocol
  checkV2Contract "hello" json
  unless (← str json "status") == "ok" do
    throw (.unavailable ""
      "incompatible_protocol: peer did not acknowledge protocol cas-computation/2")

                                                                              
                                                                         
                                                                               
def negotiateV2 (backend : String) (input output : IO.FS.Handle) :
    IO (Except PortError ReadyV2) := do
  let incompatible := fun (reason : String) => PortError.unavailable backend
    s!"incompatible_protocol: {reason}"
  let contextualize := fun error => match error with
    | .unavailable _ reason => PortError.unavailable backend reason
    | .disconnected reason => incompatible reason
    | other => other
  let ready := (← readFrame output).bind ReadyV2.decode
  let .ok ready := ready | return ready.mapError contextualize
  let hello := if ready.routineObservations then
      helloV2.setObjVal! "routine_observations" (toJson true) else helloV2
  try writeFrame input hello
  catch error => return .error (incompatible s!"cannot send hello: {error}")
  match ← readFrame output with
  | .error error => return .error (contextualize error)
  | .ok acknowledgement =>
    return (do
      let acknowledgement ← if ready.routineObservations then do
        (checkServiceFields #["op", "status", "protocol", "contract", "routine_observations"]
            acknowledgement)
          |>.mapError PortError.protocol
        let enabled ← (acknowledgement.getObjValAs? Bool "routine_observations").mapError
          PortError.protocol
        unless enabled do
          throw (incompatible "peer did not acknowledge requested routine observations")
        let fields ← acknowledgement.getObj?.mapError PortError.protocol
        pure <| Json.mkObj (fields.toList.filter (·.1 != "routine_observations"))
      else pure acknowledgement
      checkHelloV2Ack acknowledgement
      pure ready).mapError contextualize

                                                                                           
def abort (child : IO.Process.Child Stdio) : IO Unit := do
  try child.kill catch _ => pure ()
  try discard child.wait catch _ => pure ()

                                                                                           
def contractPackage : String := "cas_leaf_contracts"

                                                                                         
                                                                                          
                                                                            
def packageDir (package : String) : IO System.FilePath := do
  if package == contractPackage then
    if let some path ← IO.getEnv "CAS_LEAF_CONTRACT_PATH" then
      return path
  let manifestPath : System.FilePath := "lake-manifest.json"
  if ← manifestPath.pathExists then
    let .ok manifest := Json.parse (← IO.FS.readFile manifestPath)
      | throw <| IO.userError "cannot read the Lake package manifest"
    if (manifest.getObjValAs? String "name").toOption == some package then return "."
    if let .ok entries := (manifest.getObjVal? "packages").bind (·.getArr?) then
      if let some entry := entries.find? fun entry =>
          (entry.getObjValAs? String "name").toOption == some package then
        if let .ok path := entry.getObjValAs? String "dir" then return path
        let directory : System.FilePath :=
          (manifest.getObjValAs? String "packagesDir").toOption.getD ".lake/packages"
        let path := directory / package
        return match (entry.getObjValAs? String "subDir").toOption with
          | some subdirectory => path / subdirectory
          | none => path
  let dependency : System.FilePath := ".lake" / "packages" / package
  if ← dependency.pathExists then return dependency
  throw <| IO.userError s!"Lake package {package} is absent from the current workspace"

end CasCatalogue.Backend
