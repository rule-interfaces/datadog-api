public import Datadog_Types
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts16.V2.ProductAnalytics.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts16.V2.ProductAnalytics.Accounts.Query.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.QueryResponse
        }
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Accounts.Query: HTTP.Interface {}

extension DatadogContracts16.V2.ProductAnalytics.Accounts.Query.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/product-analytics/accounts/query"
        HTTP.Body.json(DatadogContracts16.V2.ProductAnalytics.Accounts.Query.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Accounts.Query {
    public enum RequestValues {}
}

extension DatadogContracts16.V2.ProductAnalytics.Accounts.Query.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.QueryAccountRequestData?

        public init(data: Datadog.QueryAccountRequestData? = nil) {
            self.data = data
        }
    }
}
