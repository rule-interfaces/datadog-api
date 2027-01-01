public import Datadog_Types
public import Datadog_Types_23
public import Datadog_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts3.V2.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts3.V2.Events.Search.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.EventsListResponse
        }
    }
}

extension DatadogContracts3.V2.Events.Search: HTTP.Interface {}

extension DatadogContracts3.V2.Events.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/events/search"
        HTTP.Body.json(DatadogContracts3.V2.Events.Search.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts3.V2.Events.Search {
    public enum RequestValues {}
}

extension DatadogContracts3.V2.Events.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filter: Datadog.EventsQueryFilter?
        public var options: Datadog.EventsQueryOptions?
        public var page: Datadog.EventsRequestPage?
        public var sort: String?

        public init(filter: Datadog.EventsQueryFilter? = nil, options: Datadog.EventsQueryOptions? = nil, page: Datadog.EventsRequestPage? = nil, sort: String? = nil) {
            self.filter = filter
            self.options = options
            self.page = page
            self.sort = sort
        }
    }
}
