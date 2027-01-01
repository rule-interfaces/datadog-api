public import Datadog_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension DatadogContracts9.V2.ProductAnalytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var eventFilteredQuery: DatadogContracts9.V2.ProductAnalytics.Users.EventFilteredQuery { get }
            var facetInfo: DatadogContracts9.V2.ProductAnalytics.Users.FacetInfo { get }
            var query: DatadogContracts9.V2.ProductAnalytics.Users.Query { get }
            func delete(userId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts9.V2.ProductAnalytics.Users: HTTP.Interface {}

extension DatadogContracts9.V2.ProductAnalytics.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/product-analytics/users"
        \.userId
    }
}
