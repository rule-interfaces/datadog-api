public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Update: Update.Interface, Sendable {
        public protocol Interface {
            func update(
                _ request: DatadogContracts11.V2.SecurityMonitoring.Signals.Bulk.Update.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalsBulkTriageUpdateResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Bulk.Update: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Bulk.Update.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security_monitoring/signals/bulk/update"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Signals.Bulk.Update.Request.Update.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Bulk.Update {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Bulk.Update.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityMonitoringSignalsBulkUpdateData]

        public init(data: [Datadog.SecurityMonitoringSignalsBulkUpdateData]) {
            self.data = data
        }
    }
}
