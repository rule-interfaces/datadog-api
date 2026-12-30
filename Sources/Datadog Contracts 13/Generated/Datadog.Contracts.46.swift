public import Datadog_Types
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Latest: Latest.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.LLMObsPatternsConfigResponse
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.Latest: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.Latest.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/topic-discovery-configs/latest"
    }
}
