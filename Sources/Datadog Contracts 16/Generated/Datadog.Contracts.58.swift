public import Datadog_Types
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts16.V2.Providers.Models {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pricing: Pricing.Interface, Sendable {
        public protocol Interface {
            func get(id: String, canonical: String) async throws(Datadog.Failure) -> Datadog.AiGatewayModelPricingResponse
            func replace(
                id: String,
                canonical: String,
                _ request: DatadogContracts16.V2.Providers.Models.Pricing.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.AiGatewayModelPricingResponse
            func delete(id: String, canonical: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.Providers.Models.Pricing: HTTP.Interface {}

extension DatadogContracts16.V2.Providers.Models.Pricing.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/providers"
        \.id
        "models"
        \.canonical
        "pricing"
    }
}

extension DatadogContracts16.V2.Providers.Models.Pricing.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/providers"
        \.id
        "models"
        \.canonical
        "pricing"
        HTTP.Body.json(DatadogContracts16.V2.Providers.Models.Pricing.Request.Replace.self)
    }
}

extension DatadogContracts16.V2.Providers.Models.Pricing.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/providers"
        \.id
        "models"
        \.canonical
        "pricing"
    }
}

extension DatadogContracts16.V2.Providers.Models.Pricing {
    public enum Request {}
}

extension DatadogContracts16.V2.Providers.Models.Pricing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayModelPricingRequestData

        public init(data: Datadog.AiGatewayModelPricingRequestData) {
            self.data = data
        }
    }
}
