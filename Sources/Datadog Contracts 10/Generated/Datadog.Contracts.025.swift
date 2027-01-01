public import Datadog_Types
public import Datadog_Types_15
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Rum.Query.Insight {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AggregatedLongTasks: AggregatedLongTasks.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts10.V2.Rum.Query.Insight.AggregatedLongTasks.Request.Create) async throws(Datadog.Failure) -> Datadog.AggregatedLongTasksResponse
        }
    }
}

extension DatadogContracts10.V2.Rum.Query.Insight.AggregatedLongTasks: HTTP.Interface {}

extension DatadogContracts10.V2.Rum.Query.Insight.AggregatedLongTasks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rum/query/insight/aggregated_long_tasks"
        HTTP.Body.json(DatadogContracts10.V2.Rum.Query.Insight.AggregatedLongTasks.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Rum.Query.Insight.AggregatedLongTasks {
    public enum Request {}
}

extension DatadogContracts10.V2.Rum.Query.Insight.AggregatedLongTasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AggregatedLongTasksRequestData

        public init(data: Datadog.AggregatedLongTasksRequestData) {
            self.data = data
        }
    }
}
