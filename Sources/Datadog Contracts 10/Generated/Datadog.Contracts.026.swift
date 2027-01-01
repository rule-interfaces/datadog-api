public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Rum.Query.Insight {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AggregatedWaterfall: AggregatedWaterfall.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts10.V2.Rum.Query.Insight.AggregatedWaterfall.Request.Create) async throws(Datadog.Failure) -> Datadog.AggregatedWaterfallResponse
        }
    }
}

extension DatadogContracts10.V2.Rum.Query.Insight.AggregatedWaterfall: HTTP.Interface {}

extension DatadogContracts10.V2.Rum.Query.Insight.AggregatedWaterfall.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rum/query/insight/aggregated_waterfall"
        HTTP.Body.json(DatadogContracts10.V2.Rum.Query.Insight.AggregatedWaterfall.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Rum.Query.Insight.AggregatedWaterfall {
    public enum Request {}
}

extension DatadogContracts10.V2.Rum.Query.Insight.AggregatedWaterfall.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AggregatedWaterfallRequestData

        public init(data: Datadog.AggregatedWaterfallRequestData) {
            self.data = data
        }
    }
}
