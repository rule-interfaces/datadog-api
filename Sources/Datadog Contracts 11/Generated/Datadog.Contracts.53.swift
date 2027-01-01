public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GlobalKnowledge: GlobalKnowledge.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.SecurityAgentGlobalKnowledgeResponse
            func replace(
                _ request: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.SecurityAgentGlobalKnowledgeResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/security_agent/global_knowledge"
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/security_monitoring/security_agent/global_knowledge"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge.Request.Replace.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityAgentGlobalKnowledgeUpdateData

        public init(data: Datadog.SecurityAgentGlobalKnowledgeUpdateData) {
            self.data = data
        }
    }
}
