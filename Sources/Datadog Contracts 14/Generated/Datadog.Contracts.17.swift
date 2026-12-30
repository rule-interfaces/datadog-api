public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V2.Logs.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts14.V2.Logs.Events.Search.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.LogsListResponse
        }
    }
}

extension DatadogContracts14.V2.Logs.Events.Search: HTTP.Interface {}

extension DatadogContracts14.V2.Logs.Events.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/logs/events/search"
        HTTP.Body.json(DatadogContracts14.V2.Logs.Events.Search.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts14.V2.Logs.Events.Search {
    public enum RequestValues {}
}

extension DatadogContracts14.V2.Logs.Events.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filter: Datadog.LogsQueryFilter?
        public var options: Datadog.LogsQueryOptions?
        public var page: Datadog.LogsListRequestPage?
        public var sort: String?

        public init(filter: Datadog.LogsQueryFilter? = nil, options: Datadog.LogsQueryOptions? = nil, page: Datadog.LogsListRequestPage? = nil, sort: String? = nil) {
            self.filter = filter
            self.options = options
            self.page = page
            self.sort = sort
        }
    }
}
