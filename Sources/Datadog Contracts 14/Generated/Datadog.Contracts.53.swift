public import Datadog_Types
public import Datadog_Types_12
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts14.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: DatadogContracts14.V1.Search.RequestValues.CallAsFunctionQuery) async throws(Datadog.Failure) -> Datadog.MetricSearchResponse
        }
    }
}

extension DatadogContracts14.V1.Search: HTTP.Interface {}

extension DatadogContracts14.V1.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/search"
        HTTP.Query.form(DatadogContracts14.V1.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension DatadogContracts14.V1.Search {
    public enum RequestValues {}
}

extension DatadogContracts14.V1.Search.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var q: String

        public init(q: String) {
            self.q = q
        }
    }
}
