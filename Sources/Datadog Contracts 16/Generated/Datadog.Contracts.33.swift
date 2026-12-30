public import Datadog_Types
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts16.V2.ProductAnalytics.Journey {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: DatadogContracts16.V2.ProductAnalytics.Journey.List.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.ProductAnalyticsJourneyListResponse
        }
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Journey.List: HTTP.Interface {}

extension DatadogContracts16.V2.ProductAnalytics.Journey.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/product-analytics/journey/list"
        HTTP.Body.json(DatadogContracts16.V2.ProductAnalytics.Journey.List.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Journey.List {
    public enum RequestValues {}
}

extension DatadogContracts16.V2.ProductAnalytics.Journey.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProductAnalyticsJourneyListRequestData

        public init(data: Datadog.ProductAnalyticsJourneyListRequestData) {
            self.data = data
        }
    }
}
