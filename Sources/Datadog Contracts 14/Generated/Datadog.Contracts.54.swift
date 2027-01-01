public import Datadog_Types
public import Datadog_Types_8
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V1.SecurityAnalytics.Signals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AddToIncident: AddToIncident.Interface, Sendable {
        public protocol Interface {
            func update(
                signalId: String,
                _ request: DatadogContracts14.V1.SecurityAnalytics.Signals.AddToIncident.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.SuccessfulSignalUpdateResponse
        }
    }
}

extension DatadogContracts14.V1.SecurityAnalytics.Signals.AddToIncident: HTTP.Interface {}

extension DatadogContracts14.V1.SecurityAnalytics.Signals.AddToIncident.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/security_analytics/signals"
        \.signalId
        "add_to_incident"
        HTTP.Body.json(DatadogContracts14.V1.SecurityAnalytics.Signals.AddToIncident.Request.Update.self)
    }
}

extension DatadogContracts14.V1.SecurityAnalytics.Signals.AddToIncident {
    public enum Request {}
}

extension DatadogContracts14.V1.SecurityAnalytics.Signals.AddToIncident.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var incidentId: Int64
        public var addToSignalTimeline: Bool?
        public var version: Int64?

        public init(incidentId: Int64, addToSignalTimeline: Bool? = nil, version: Int64? = nil) {
            self.incidentId = incidentId
            self.addToSignalTimeline = addToSignalTimeline
            self.version = version
        }
    }
}
