public import Datadog_Types
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts16.V2.ProductAnalytics.Journey {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: DatadogContracts16.V2.ProductAnalytics.Journey.Timeseries.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.ProductAnalyticsJourneyTimeseriesResponse
        }
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Journey.Timeseries: HTTP.Interface {}

extension DatadogContracts16.V2.ProductAnalytics.Journey.Timeseries.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/product-analytics/journey/timeseries"
        HTTP.Body.json(DatadogContracts16.V2.ProductAnalytics.Journey.Timeseries.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Journey.Timeseries {
    public enum RequestValues {}
}

extension DatadogContracts16.V2.ProductAnalytics.Journey.Timeseries.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProductAnalyticsFormulaJourneyRequestData

        public init(data: Datadog.ProductAnalyticsFormulaJourneyRequestData) {
            self.data = data
        }
    }
}
