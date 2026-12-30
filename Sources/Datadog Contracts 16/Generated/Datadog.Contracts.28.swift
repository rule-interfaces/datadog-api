public import Datadog_Types
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts16.V2.ProductAnalytics.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: DatadogContracts16.V2.ProductAnalytics.Analytics.List.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.ProductAnalyticsAnalyticsListResponse
        }
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Analytics.List: HTTP.Interface {}

extension DatadogContracts16.V2.ProductAnalytics.Analytics.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/product-analytics/analytics/list"
        HTTP.Body.json(DatadogContracts16.V2.ProductAnalytics.Analytics.List.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Analytics.List {
    public enum RequestValues {}
}

extension DatadogContracts16.V2.ProductAnalytics.Analytics.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProductAnalyticsAnalyticsListRequestData

        public init(data: Datadog.ProductAnalyticsAnalyticsListRequestData) {
            self.data = data
        }
    }
}
