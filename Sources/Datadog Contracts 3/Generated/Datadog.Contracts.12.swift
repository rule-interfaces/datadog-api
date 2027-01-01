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

extension DatadogContracts3.V2.Dem.Journeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: DatadogContracts3.V2.Dem.Journeys.Search.RequestValues.CallAsFunctionQuery) async throws(Datadog.Failure) -> Datadog.DemJourneysListResponse
        }
    }
}

extension DatadogContracts3.V2.Dem.Journeys.Search: HTTP.Interface {}

extension DatadogContracts3.V2.Dem.Journeys.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/dem/journeys/search"
        HTTP.Query.form(DatadogContracts3.V2.Dem.Journeys.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension DatadogContracts3.V2.Dem.Journeys.Search {
    public enum RequestValues {}
}

extension DatadogContracts3.V2.Dem.Journeys.Search.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form::Form.Coded {
        public var query: String?
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?
        public var creator: String?
        public var team: String?
        public var appId: String?

        public init(query: String? = nil, pageOffset: Int64? = nil, pageLimit: Int64? = nil, creator: String? = nil, team: String? = nil, appId: String? = nil) {
            self.query = query
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
            self.creator = creator
            self.team = team
            self.appId = appId
        }
    }
}
