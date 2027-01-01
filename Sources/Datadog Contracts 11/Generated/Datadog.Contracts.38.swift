public import Datadog_Types
public import Datadog_Types_23
public import Datadog_Types_7
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts11.V2.SecurityMonitoring.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Convert: Convert.Interface, Sendable {
        public protocol Interface {
            var bulk: DatadogContracts11.V2.SecurityMonitoring.Rules.Convert.Bulk { get }
            func callAsFunction(_ request: Datadog.SecurityMonitoringRuleConvertPayload) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleConvertResponse
            func get(ruleId: String) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleConvertResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Convert: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Convert.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/rules/convert"
        HTTP.Body.json(Datadog.SecurityMonitoringRuleConvertPayload.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Convert.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/security_monitoring/rules/proposals/{}")
        "api/v2/security_monitoring/rules"
        \.ruleId
        "convert"
    }
}
