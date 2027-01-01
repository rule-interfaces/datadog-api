public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.Spans.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aggregate: Aggregate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts12.V2.Spans.Analytics.Aggregate.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.SpansAggregateResponse
        }
    }
}

extension DatadogContracts12.V2.Spans.Analytics.Aggregate: HTTP.Interface {}

extension DatadogContracts12.V2.Spans.Analytics.Aggregate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/spans/analytics/aggregate"
        HTTP.Body.json(DatadogContracts12.V2.Spans.Analytics.Aggregate.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts12.V2.Spans.Analytics.Aggregate {
    public enum RequestValues {}
}

extension DatadogContracts12.V2.Spans.Analytics.Aggregate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SpansAggregateData?

        public init(data: Datadog.SpansAggregateData? = nil) {
            self.data = data
        }
    }
}
