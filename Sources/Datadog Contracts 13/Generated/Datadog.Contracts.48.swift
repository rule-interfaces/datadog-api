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

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Status.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.LLMObsPatternsRunStatusResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Status: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/topic-discovery-runs/status"
        HTTP.Query.form(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Status.Request.GetQuery.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Status {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Status.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var configId: String

        public init(configId: String) {
            self.configId = configId
        }
    }
}
