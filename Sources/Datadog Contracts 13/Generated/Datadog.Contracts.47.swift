public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.LlmObs.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TopicDiscoveryConfigs: TopicDiscoveryConfigs.Interface, Sendable {
        public protocol Interface {
            var latest: DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.Latest { get }
            func list() async throws(Datadog.Failure) -> Datadog.LLMObsPatternsConfigsResponse
            func replace(_ request: DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.Request.Replace) async throws(Datadog.Failure) -> Datadog.LLMObsPatternsConfigResponse
            func delete(configId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs: HTTP.Interface {}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/llm-obs/v1/topic-discovery-configs"
    }
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/llm-obs/v1/topic-discovery-configs"
        HTTP.Body.json(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.Request.Replace.self)
    }
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/llm-obs/v1/topic-discovery-configs"
        \.configId
    }
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs {
    public enum Request {}
}

extension DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsPatternsConfigUpsertRequestData

        public init(data: Datadog.LLMObsPatternsConfigUpsertRequestData) {
            self.data = data
        }
    }
}
