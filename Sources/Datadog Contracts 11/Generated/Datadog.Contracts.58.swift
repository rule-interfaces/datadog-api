public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OutreachPolicy: OutreachPolicy.Interface, Sendable {
        public protocol Interface {
            var allowedDomains: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.AllowedDomains { get }
            var rules: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Rules { get }
            func get() async throws(Datadog.Failure) -> Datadog.SecurityAgentOutreachPolicyResponse
            func replace(_ request: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Request.Replace) async throws(Datadog.Failure) -> Datadog.SecurityAgentOutreachModeResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/security_agent/outreach_policy"
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/security_monitoring/security_agent/outreach_policy"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Request.Replace.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityAgentOutreachModeUpdateData

        public init(data: Datadog.SecurityAgentOutreachModeUpdateData) {
            self.data = data
        }
    }
}
