public import Datadog_Types
public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts5.V2.Ci.Tests.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aggregate: Aggregate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts5.V2.Ci.Tests.Analytics.Aggregate.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.CIAppTestsAnalyticsAggregateResponse
        }
    }
}

extension DatadogContracts5.V2.Ci.Tests.Analytics.Aggregate: HTTP.Interface {}

extension DatadogContracts5.V2.Ci.Tests.Analytics.Aggregate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/ci/tests/analytics/aggregate"
        HTTP.Body.json(DatadogContracts5.V2.Ci.Tests.Analytics.Aggregate.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts5.V2.Ci.Tests.Analytics.Aggregate {
    public enum RequestValues {}
}

extension DatadogContracts5.V2.Ci.Tests.Analytics.Aggregate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var compute: [Datadog.CIAppCompute]?
        public var filter: Datadog.CIAppTestsQueryFilter?
        public var groupBy: [Datadog.CIAppTestsGroupBy]?
        public var options: Datadog.CIAppQueryOptions?

        public init(compute: [Datadog.CIAppCompute]? = nil, filter: Datadog.CIAppTestsQueryFilter? = nil, groupBy: [Datadog.CIAppTestsGroupBy]? = nil, options: Datadog.CIAppQueryOptions? = nil) {
            self.compute = compute
            self.filter = filter
            self.groupBy = groupBy
            self.options = options
        }
    }
}
