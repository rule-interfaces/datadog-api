public import Datadog_Types
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts16.V2.ProductAnalytics.Journey {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Funnel: Funnel.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: DatadogContracts16.V2.ProductAnalytics.Journey.Funnel.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.ProductAnalyticsJourneyFunnelResponse
        }
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Journey.Funnel: HTTP.Interface {}

extension DatadogContracts16.V2.ProductAnalytics.Journey.Funnel.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/product-analytics/journey/funnel"
        HTTP.Body.json(DatadogContracts16.V2.ProductAnalytics.Journey.Funnel.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Journey.Funnel {
    public enum RequestValues {}
}

extension DatadogContracts16.V2.ProductAnalytics.Journey.Funnel.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProductAnalyticsJourneyFunnelRequestData

        public init(data: Datadog.ProductAnalyticsJourneyFunnelRequestData) {
            self.data = data
        }
    }
}
