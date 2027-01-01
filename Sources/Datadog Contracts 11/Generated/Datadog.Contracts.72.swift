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

extension DatadogContracts11.V2.SecurityMonitoring.Signals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Incidents: Incidents.Interface, Sendable {
        public protocol Interface {
            func update(
                signalId: String,
                _ request: DatadogContracts11.V2.SecurityMonitoring.Signals.Incidents.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalTriageUpdateResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Incidents: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Incidents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security_monitoring/signals"
        \.signalId
        "incidents"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Signals.Incidents.Request.Update.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Incidents {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Incidents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringSignalIncidentsUpdateData

        public init(data: Datadog.SecurityMonitoringSignalIncidentsUpdateData) {
            self.data = data
        }
    }
}
