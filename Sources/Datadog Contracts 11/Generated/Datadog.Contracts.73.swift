public import Datadog_Types
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts11.V2.SecurityMonitoring.Signals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InvestigationQueries: InvestigationQueries.Interface, Sendable {
        public protocol Interface {
            func list(signalId: String) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalSuggestedActionsResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.InvestigationQueries: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.InvestigationQueries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/signals"
        \.signalId
        "investigation_queries"
    }
}
