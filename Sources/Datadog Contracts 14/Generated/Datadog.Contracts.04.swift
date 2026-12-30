public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_23
public import Datadog_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V2.Logs.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aggregate: Aggregate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts14.V2.Logs.Analytics.Aggregate.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.LogsAggregateResponse
        }
    }
}

extension DatadogContracts14.V2.Logs.Analytics.Aggregate: HTTP.Interface {}

extension DatadogContracts14.V2.Logs.Analytics.Aggregate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/logs/analytics/aggregate"
        HTTP.Body.json(DatadogContracts14.V2.Logs.Analytics.Aggregate.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts14.V2.Logs.Analytics.Aggregate {
    public enum RequestValues {}
}

extension DatadogContracts14.V2.Logs.Analytics.Aggregate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var compute: [Datadog.LogsCompute]?
        public var filter: Datadog.LogsQueryFilter?
        public var groupBy: [Datadog.LogsGroupBy]?
        public var options: Datadog.LogsQueryOptions?
        public var page: Datadog.LogsAggregateRequestPage?

        public init(
            compute: [Datadog.LogsCompute]? = nil,
            filter: Datadog.LogsQueryFilter? = nil,
            groupBy: [Datadog.LogsGroupBy]? = nil,
            options: Datadog.LogsQueryOptions? = nil,
            page: Datadog.LogsAggregateRequestPage? = nil
        ) {
            self.compute = compute
            self.filter = filter
            self.groupBy = groupBy
            self.options = options
            self.page = page
        }
    }
}
