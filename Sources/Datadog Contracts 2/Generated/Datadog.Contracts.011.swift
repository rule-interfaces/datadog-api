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

extension DatadogContracts2.V2.Ci.Pipelines.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts2.V2.Ci.Pipelines.Events.Search.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.CIAppPipelineEventsResponse
        }
    }
}

extension DatadogContracts2.V2.Ci.Pipelines.Events.Search: HTTP.Interface {}

extension DatadogContracts2.V2.Ci.Pipelines.Events.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/ci/pipelines/events/search"
        HTTP.Body.json(DatadogContracts2.V2.Ci.Pipelines.Events.Search.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts2.V2.Ci.Pipelines.Events.Search {
    public enum RequestValues {}
}

extension DatadogContracts2.V2.Ci.Pipelines.Events.Search.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var filter: Datadog.CIAppPipelinesQueryFilter?
        public var options: Datadog.CIAppQueryOptions?
        public var page: Datadog.CIAppQueryPageOptions?
        public var sort: String?

        public init(filter: Datadog.CIAppPipelinesQueryFilter? = nil, options: Datadog.CIAppQueryOptions? = nil, page: Datadog.CIAppQueryPageOptions? = nil, sort: String? = nil) {
            self.filter = filter
            self.options = options
            self.page = page
            self.sort = sort
        }
    }
}
