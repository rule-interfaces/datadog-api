public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_23
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.LlmObs.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TopicDiscoveryRuns: TopicDiscoveryRuns.Interface, Sendable {
        public protocol Interface {
            var status: DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Status { get }
            func list(_ query: DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.LLMObsPatternsRunsResponse
            func create(_ request: DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Request.Create) async throws(Datadog.Failure) -> Datadog.LLMObsPatternsTriggerResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/topic-discovery-runs"
        HTTP.Query.form(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/llm-obs/v1/topic-discovery-runs"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Request.Create.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var configId: String

        public init(configId: String) {
            self.configId = configId
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsPatternsTriggerRequestData

        public init(data: Datadog.LLMObsPatternsTriggerRequestData) {
            self.data = data
        }
    }
}
