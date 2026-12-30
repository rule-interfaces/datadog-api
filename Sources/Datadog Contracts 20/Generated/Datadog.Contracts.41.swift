public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts20.V2.Synthetics.Variables {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jsonpatch: Jsonpatch.Interface, Sendable {
        public protocol Interface {
            func update(variableId: String, _ request: DatadogContracts20.V2.Synthetics.Variables.Jsonpatch.Request.Update) async throws(Datadog.Failure) -> Datadog.GlobalVariableResponse
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Variables.Jsonpatch: HTTP.Interface {}

extension DatadogContracts20.V2.Synthetics.Variables.Jsonpatch.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/synthetics/variables"
        \.variableId
        "jsonpatch"
        HTTP.Body.json(DatadogContracts20.V2.Synthetics.Variables.Jsonpatch.Request.Update.self)
    }
}

extension DatadogContracts20.V2.Synthetics.Variables.Jsonpatch {
    public enum Request {}
}

extension DatadogContracts20.V2.Synthetics.Variables.Jsonpatch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GlobalVariableJsonPatchRequestData

        public init(data: Datadog.GlobalVariableJsonPatchRequestData) {
            self.data = data
        }
    }
}
