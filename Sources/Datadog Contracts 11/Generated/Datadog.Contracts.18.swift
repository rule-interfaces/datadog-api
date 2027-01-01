public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Datadog.SecurityMonitoringRuleCreatePayload) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSuppressionsResponse
            func get(ruleId: String) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSuppressionsResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Rules: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/configuration/suppressions/rules"
        HTTP.Body.json(Datadog.SecurityMonitoringRuleCreatePayload.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/configuration/suppressions/rules"
        \.ruleId
    }
}
