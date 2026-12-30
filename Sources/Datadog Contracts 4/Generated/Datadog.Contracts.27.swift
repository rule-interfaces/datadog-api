public import Datadog_Types
public import Datadog_Types_1
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts4.V2.Audit.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts4.V2.Audit.Events.Search.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.AuditLogsEventsResponse
        }
    }
}

extension DatadogContracts4.V2.Audit.Events.Search: HTTP.Interface {}

extension DatadogContracts4.V2.Audit.Events.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/audit/events/search"
        HTTP.Body.json(DatadogContracts4.V2.Audit.Events.Search.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts4.V2.Audit.Events.Search {
    public enum RequestValues {}
}

extension DatadogContracts4.V2.Audit.Events.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filter: Datadog.AuditLogsQueryFilter?
        public var options: Datadog.AuditLogsQueryOptions?
        public var page: Datadog.AuditLogsQueryPageOptions?
        public var sort: String?

        public init(filter: Datadog.AuditLogsQueryFilter? = nil, options: Datadog.AuditLogsQueryOptions? = nil, page: Datadog.AuditLogsQueryPageOptions? = nil, sort: String? = nil) {
            self.filter = filter
            self.options = options
            self.page = page
            self.sort = sort
        }
    }
}
