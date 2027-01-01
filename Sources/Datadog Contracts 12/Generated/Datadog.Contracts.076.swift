public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.Synthetics.Suites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jsonpatch: Jsonpatch.Interface, Sendable {
        public protocol Interface {
            func update(publicId: String, _ request: DatadogContracts12.V2.Synthetics.Suites.Jsonpatch.Request.Update) async throws(Datadog.Failure) -> Datadog.SyntheticsSuiteResponse
        }
    }
}

extension DatadogContracts12.V2.Synthetics.Suites.Jsonpatch: HTTP.Interface {}

extension DatadogContracts12.V2.Synthetics.Suites.Jsonpatch.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/synthetics/suites"
        \.publicId
        "jsonpatch"
        HTTP.Body.json(DatadogContracts12.V2.Synthetics.Suites.Jsonpatch.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Synthetics.Suites.Jsonpatch {
    public enum Request {}
}

extension DatadogContracts12.V2.Synthetics.Suites.Jsonpatch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SuiteJsonPatchRequestData

        public init(data: Datadog.SuiteJsonPatchRequestData) {
            self.data = data
        }
    }
}
