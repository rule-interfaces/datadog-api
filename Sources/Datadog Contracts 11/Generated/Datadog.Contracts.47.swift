public import Datadog_Types
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts11.V2.SecurityMonitoring.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Restore: Restore.Interface, Sendable {
        public protocol Interface {
            func update(ruleId: String, version: Int64) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Restore: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Restore.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/rules"
        \.ruleId
        "restore"
        \.version
    }
}
