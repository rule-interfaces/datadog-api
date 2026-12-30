public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.LlmObs.V1.Experimentation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts13.V2.LlmObs.V1.Experimentation.Analytics.Request.Create) async throws(Datadog.Failure) -> Datadog.LLMObsExperimentationAnalyticsResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Experimentation.Analytics: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.Experimentation.Analytics.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1/experimentation/analytics"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.Experimentation.Analytics.Request.Create.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.Experimentation.Analytics {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.Experimentation.Analytics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsExperimentationAnalyticsDataRequest

        public init(data: Datadog.LLMObsExperimentationAnalyticsDataRequest) {
            self.data = data
        }
    }
}
