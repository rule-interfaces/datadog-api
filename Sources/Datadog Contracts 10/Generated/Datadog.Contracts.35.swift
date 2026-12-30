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

extension DatadogContracts10.V2.Incidents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: DatadogContracts10.V2.Incidents.Search.RequestValues.CallAsFunctionQuery) async throws(Datadog.Failure) -> Datadog.IncidentSearchResponse
        }
    }
}

extension DatadogContracts10.V2.Incidents.Search: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/search"
        HTTP.Query.form(DatadogContracts10.V2.Incidents.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension DatadogContracts10.V2.Incidents.Search {
    public enum RequestValues {}
}

extension DatadogContracts10.V2.Incidents.Search.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var query: String
        public var include: DatadogContracts10.V2.Incidents.Search.RequestValues.CallAsFunctionQuery.Include?
        public var sort: String?
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[offset]")
        public var pageOffset: Int64?

        public init(
            query: String,
            include: DatadogContracts10.V2.Incidents.Search.RequestValues.CallAsFunctionQuery.Include? = nil,
            sort: String? = nil,
            pageSize: Int64? = nil,
            pageOffset: Int64? = nil
        ) {
            self.query = query
            self.include = include
            self.sort = sort
            self.pageSize = pageSize
            self.pageOffset = pageOffset
        }
    }
}

extension DatadogContracts10.V2.Incidents.Search.RequestValues.CallAsFunctionQuery.Include {
    public var description: String { rawValue }
}

extension DatadogContracts10.V2.Incidents.Search.RequestValues.CallAsFunctionQuery {
    public enum Include: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case users
        case attachments
    }
}
