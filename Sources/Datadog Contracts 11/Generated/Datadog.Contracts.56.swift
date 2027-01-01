public import Datadog_Types
public import Datadog_Types_14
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
    public struct AllowedDomains: AllowedDomains.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.SecurityAgentOutreachPolicyResponse
            func delete(domain: String) async throws(Datadog.Failure) -> Datadog.SecurityAgentOutreachPolicyResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/security_agent/outreach_policy/allowed_domains"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security_monitoring/security_agent/outreach_policy/allowed_domains"
        \.domain
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityAgentOutreachDomainAddRequestData

        public init(data: Datadog.SecurityAgentOutreachDomainAddRequestData) {
            self.data = data
        }
    }
}
