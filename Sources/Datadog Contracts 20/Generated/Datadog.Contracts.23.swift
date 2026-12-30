public import Datadog_Types
public import Datadog_Types_23
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts20.V2.Synthetics.Suites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: DatadogContracts20.V2.Synthetics.Suites.Search.RequestValues.CallAsFunctionQuery) async throws(Datadog.Failure) -> Datadog.SyntheticsSuiteSearchResponse
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Suites.Search: HTTP.Interface {}

extension DatadogContracts20.V2.Synthetics.Suites.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/synthetics/suites/search"
        HTTP.Query.form(DatadogContracts20.V2.Synthetics.Suites.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension DatadogContracts20.V2.Synthetics.Suites.Search {
    public enum RequestValues {}
}

extension DatadogContracts20.V2.Synthetics.Suites.Search.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var query: String?
        public var sort: String?
        public var facetsOnly: Bool?
        public var start: Int64?
        public var count: Int64?

        public init(query: String? = nil, sort: String? = nil, facetsOnly: Bool? = nil, start: Int64? = nil, count: Int64? = nil) {
            self.query = query
            self.sort = sort
            self.facetsOnly = facetsOnly
            self.start = start
            self.count = count
        }
    }
}
