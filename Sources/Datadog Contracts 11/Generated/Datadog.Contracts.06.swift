public import Datadog_Types
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func get(ruleId: String) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringCriticalAssetsResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Rules: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.CriticalAssets.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/configuration/critical_assets/rules"
        \.ruleId
    }
}
