public import Datadog_Types
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts16.V2.ProductAnalytics.Retention {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: DatadogContracts16.V2.ProductAnalytics.Retention.List.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.ProductAnalyticsRetentionListResponse
        }
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Retention.List: HTTP.Interface {}

extension DatadogContracts16.V2.ProductAnalytics.Retention.List.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/product-analytics/retention/list"
        HTTP.Body.json(DatadogContracts16.V2.ProductAnalytics.Retention.List.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Retention.List {
    public enum RequestValues {}
}

extension DatadogContracts16.V2.ProductAnalytics.Retention.List.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ProductAnalyticsRetentionListRequestData

        public init(data: Datadog.ProductAnalyticsRetentionListRequestData) {
            self.data = data
        }
    }
}
