public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_23
public import Datadog_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Rum.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aggregate: Aggregate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts10.V2.Rum.Analytics.Aggregate.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.RUMAnalyticsAggregateResponse
        }
    }
}

extension DatadogContracts10.V2.Rum.Analytics.Aggregate: HTTP.Interface {}

extension DatadogContracts10.V2.Rum.Analytics.Aggregate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rum/analytics/aggregate"
        HTTP.Body.json(DatadogContracts10.V2.Rum.Analytics.Aggregate.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts10.V2.Rum.Analytics.Aggregate {
    public enum RequestValues {}
}

extension DatadogContracts10.V2.Rum.Analytics.Aggregate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var compute: [Datadog.RUMCompute]?
        public var filter: Datadog.RUMQueryFilter?
        public var groupBy: [Datadog.RUMGroupBy]?
        public var options: Datadog.RUMQueryOptions?
        public var page: Datadog.RUMQueryPageOptions?

        public init(
            compute: [Datadog.RUMCompute]? = nil,
            filter: Datadog.RUMQueryFilter? = nil,
            groupBy: [Datadog.RUMGroupBy]? = nil,
            options: Datadog.RUMQueryOptions? = nil,
            page: Datadog.RUMQueryPageOptions? = nil
        ) {
            self.compute = compute
            self.filter = filter
            self.groupBy = groupBy
            self.options = options
            self.page = page
        }
    }
}
