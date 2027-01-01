public import Datadog_Types
public import Datadog_Types_18
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts11.V2.SecurityMonitoring.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MatchingSignals: MatchingSignals.Interface, Sendable {
        public protocol Interface {
            func list(eventId: String, _ query: DatadogContracts11.V2.SecurityMonitoring.Events.MatchingSignals.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.MatchingSignalsResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Events.MatchingSignals: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Events.MatchingSignals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/events"
        \.eventId
        "matching_signals"
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.Events.MatchingSignals.Request.ListQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Events.MatchingSignals {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Events.MatchingSignals.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var track: String

        public init(track: String) {
            self.track = track
        }
    }
}
