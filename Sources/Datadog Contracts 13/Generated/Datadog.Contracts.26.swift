public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.LlmObs.V1.Evaluators {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Custom: Custom.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.LLMObsCustomEvalConfigListResponse
            func get(evalName: String) async throws(Datadog.Failure) -> Datadog.LLMObsCustomEvalConfigResponse
            func replace(evalName: String, _ request: DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom.Request.Replace) async throws(Datadog.Failure)
            func delete(evalName: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/evaluators/custom"
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/evaluators/custom"
        \.evalName
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/llm-obs/v1/evaluators/custom"
        \.evalName
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom.Request.Replace.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/llm-obs/v1/evaluators/custom"
        \.evalName
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsCustomEvalConfigUpdateData

        public init(data: Datadog.LLMObsCustomEvalConfigUpdateData) {
            self.data = data
        }
    }
}
