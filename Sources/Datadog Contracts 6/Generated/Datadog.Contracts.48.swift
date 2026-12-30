public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts6.V2.Cost.Recommendations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aggregate: Aggregate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts6.V2.Cost.Recommendations.Aggregate.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.RecommendationsAggregateResponse
        }
    }
}

extension DatadogContracts6.V2.Cost.Recommendations.Aggregate: HTTP.Interface {}

extension DatadogContracts6.V2.Cost.Recommendations.Aggregate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cost/recommendations/aggregate"
        HTTP.Body.json(DatadogContracts6.V2.Cost.Recommendations.Aggregate.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts6.V2.Cost.Recommendations.Aggregate {
    public enum RequestValues {}
}

extension DatadogContracts6.V2.Cost.Recommendations.Aggregate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RecommendationsAggregateRequestData

        public init(data: Datadog.RecommendationsAggregateRequestData) {
            self.data = data
        }
    }
}
