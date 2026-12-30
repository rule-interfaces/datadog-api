public import Datadog_Types
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts13.V2.LlmObs.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TopicDiscoveryTemplates: TopicDiscoveryTemplates.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.LLMObsPatternsTemplatesResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTemplates: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTemplates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/topic-discovery-templates"
    }
}
