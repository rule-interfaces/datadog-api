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
    public struct Scalar: Scalar.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: DatadogContracts16.V2.ProductAnalytics.Journey.Scalar.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.ProductAnalyticsJourneyScalarResponse
        }
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Journey.Scalar: HTTP.Interface {}

extension DatadogContracts16.V2.ProductAnalytics.Journey.Scalar.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/product-analytics/journey/scalar"
        HTTP.Body.json(DatadogContracts16.V2.ProductAnalytics.Journey.Scalar.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Journey.Scalar {
    public enum RequestValues {}
}

extension DatadogContracts16.V2.ProductAnalytics.Journey.Scalar.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProductAnalyticsJourneyScalarRequestData

        public init(data: Datadog.ProductAnalyticsJourneyScalarRequestData) {
            self.data = data
        }
    }
}
