import Coder_Macros
public import Datadog_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts14.V1.Slo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: DatadogContracts14.V1.Slo.Search.RequestValues.CallAsFunctionQuery) async throws(Datadog.Failure) -> Datadog.SearchSLOResponse
        }
    }
}

extension DatadogContracts14.V1.Slo.Search: HTTP.Interface {}

extension DatadogContracts14.V1.Slo.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/slo/search"
        HTTP.Query.form(DatadogContracts14.V1.Slo.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension DatadogContracts14.V1.Slo.Search {
    public enum RequestValues {}
}

extension DatadogContracts14.V1.Slo.Search.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var query: String?
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        public var includeFacets: Bool?

        public init(query: String? = nil, pageSize: Int64? = nil, pageNumber: Int64? = nil, includeFacets: Bool? = nil) {
            self.query = query
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.includeFacets = includeFacets
        }
    }
}
