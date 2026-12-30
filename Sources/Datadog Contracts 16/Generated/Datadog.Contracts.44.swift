public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts16.V2.ProductAnalytics.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FacetInfo: FacetInfo.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts16.V2.ProductAnalytics.Users.FacetInfo.Request.Create) async throws(Datadog.Failure) -> Datadog.FacetInfoResponse
        }
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Users.FacetInfo: HTTP.Interface {}

extension DatadogContracts16.V2.ProductAnalytics.Users.FacetInfo.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/product-analytics/users/facet_info"
        HTTP.Body.json(DatadogContracts16.V2.ProductAnalytics.Users.FacetInfo.Request.Create.self)
    }
}

extension DatadogContracts16.V2.ProductAnalytics.Users.FacetInfo {
    public enum Request {}
}

extension DatadogContracts16.V2.ProductAnalytics.Users.FacetInfo.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FacetInfoRequestData?

        public init(data: Datadog.FacetInfoRequestData? = nil) {
            self.data = data
        }
    }
}
