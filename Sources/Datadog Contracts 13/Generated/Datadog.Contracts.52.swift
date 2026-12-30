public import Datadog_Types
public import Datadog_Types_21
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts13.V2.LlmObs.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TopicDiscoveryTopics: TopicDiscoveryTopics.Interface, Sendable {
        public protocol Interface {
            var withClusterPoints: DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTopics.WithClusterPoints { get }
            func list(_ query: DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTopics.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.LLMObsPatternsTopicsResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTopics: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTopics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/topic-discovery-topics"
        HTTP.Query.form(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTopics.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTopics {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTopics.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var configId: String
        public var runId: String?

        public init(configId: String, runId: String? = nil) {
            self.configId = configId
            self.runId = runId
        }
    }
}
