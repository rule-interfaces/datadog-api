public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Rules.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.SecurityAgentOutreachPolicyResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Rules: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/security_agent/outreach_policy/rules"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Rules.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Rules {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityAgentOutreachRulesUpdateRequestData

        public init(data: Datadog.SecurityAgentOutreachRulesUpdateRequestData) {
            self.data = data
        }
    }
}
