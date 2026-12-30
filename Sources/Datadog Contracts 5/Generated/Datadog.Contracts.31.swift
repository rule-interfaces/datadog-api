public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts5.V2.Ci {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pipeline: Pipeline.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts5.V2.Ci.Pipeline.Request.Create) async throws(Datadog.Failure) -> JSON
        }
    }
}

extension DatadogContracts5.V2.Ci.Pipeline: HTTP.Interface {}

extension DatadogContracts5.V2.Ci.Pipeline.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/ci/pipeline"
        HTTP.Body.json(DatadogContracts5.V2.Ci.Pipeline.Request.Create.self)
    }
}

extension DatadogContracts5.V2.Ci.Pipeline {
    public enum Request {}
}

extension DatadogContracts5.V2.Ci.Pipeline.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CIAppCreatePipelineEventRequestDataSingleOrArray?

        public init(data: Datadog.CIAppCreatePipelineEventRequestDataSingleOrArray? = nil) {
            self.data = data
        }
    }
}
