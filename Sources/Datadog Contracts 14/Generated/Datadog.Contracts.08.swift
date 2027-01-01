public import Datadog_Types
public import Datadog_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts14.V1.Hosts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Totals: Totals.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts14.V1.Hosts.Totals.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.HostTotals
        }
    }
}

extension DatadogContracts14.V1.Hosts.Totals: HTTP.Interface {}

extension DatadogContracts14.V1.Hosts.Totals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/hosts/totals"
        HTTP.Query.form(DatadogContracts14.V1.Hosts.Totals.Request.GetQuery.self)
    }
}

extension DatadogContracts14.V1.Hosts.Totals {
    public enum Request {}
}

extension DatadogContracts14.V1.Hosts.Totals.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var from: Int64?

        public init(from: Int64? = nil) {
            self.from = from
        }
    }
}
