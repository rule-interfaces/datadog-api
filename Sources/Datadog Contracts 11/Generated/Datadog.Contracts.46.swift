public import Datadog_Types
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts11.V2.SecurityMonitoring.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validation: Validation.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Datadog.SecurityMonitoringRuleValidatePayload) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Validation: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Validation.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/rules/validation"
        HTTP.Body.json(Datadog.SecurityMonitoringRuleValidatePayload.self)
    }
}
