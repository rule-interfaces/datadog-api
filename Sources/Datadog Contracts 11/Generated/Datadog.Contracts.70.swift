public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.Signals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assignee: Assignee.Interface, Sendable {
        public protocol Interface {
            func update(
                signalId: String,
                _ request: DatadogContracts11.V2.SecurityMonitoring.Signals.Assignee.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalTriageUpdateResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Assignee: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Assignee.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("api/v2/security_monitoring/signals/bulk/assignee")
        "api/v2/security_monitoring/signals"
        \.signalId
        "assignee"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Signals.Assignee.Request.Update.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Assignee {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Assignee.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringSignalAssigneeUpdateData

        public init(data: Datadog.SecurityMonitoringSignalAssigneeUpdateData) {
            self.data = data
        }
    }
}
