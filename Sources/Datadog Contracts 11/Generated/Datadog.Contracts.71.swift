public import Datadog_Types
public import Datadog_Types_19
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts11.V2.SecurityMonitoring.Signals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entities: Entities.Interface, Sendable {
        public protocol Interface {
            func get(signalId: String, _ query: DatadogContracts11.V2.SecurityMonitoring.Signals.Entities.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.SignalEntitiesResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Entities: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Entities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/signals"
        \.signalId
        "entities"
        HTTP.Query.form(DatadogContracts11.V2.SecurityMonitoring.Signals.Entities.Request.GetQuery.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Entities {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Signals.Entities.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var limit: Int32?

        public init(limit: Int32? = nil) {
            self.limit = limit
        }
    }
}
