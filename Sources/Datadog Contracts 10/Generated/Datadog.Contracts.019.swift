public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Rum.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts10.V2.Rum.Events.Search.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.RUMEventsResponse
        }
    }
}

extension DatadogContracts10.V2.Rum.Events.Search: HTTP.Interface {}

extension DatadogContracts10.V2.Rum.Events.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rum/events/search"
        HTTP.Body.json(DatadogContracts10.V2.Rum.Events.Search.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts10.V2.Rum.Events.Search {
    public enum RequestValues {}
}

extension DatadogContracts10.V2.Rum.Events.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filter: Datadog.RUMQueryFilter?
        public var options: Datadog.RUMQueryOptions?
        public var page: Datadog.RUMQueryPageOptions?
        public var sort: String?

        public init(filter: Datadog.RUMQueryFilter? = nil, options: Datadog.RUMQueryOptions? = nil, page: Datadog.RUMQueryPageOptions? = nil, sort: String? = nil) {
            self.filter = filter
            self.options = options
            self.page = page
            self.sort = sort
        }
    }
}
