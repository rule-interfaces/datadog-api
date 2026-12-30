public import Datadog_Types
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts16.V2.Providers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ModelPricing: ModelPricing.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: DatadogContracts16.V2.Providers.ModelPricing.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.AiGatewayModelPricingResponse
            func replace(
                id: String,
                _ query: DatadogContracts16.V2.Providers.ModelPricing.Request.ReplaceQuery,
                _ request: DatadogContracts16.V2.Providers.ModelPricing.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.AiGatewayModelPricingResponse
            func delete(id: String, _ query: DatadogContracts16.V2.Providers.ModelPricing.Request.DeleteQuery) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.Providers.ModelPricing: HTTP.Interface {}

extension DatadogContracts16.V2.Providers.ModelPricing.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/providers"
        \.id
        "model-pricing"
        HTTP.Query.form(DatadogContracts16.V2.Providers.ModelPricing.Request.GetQuery.self)
    }
}

extension DatadogContracts16.V2.Providers.ModelPricing.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/providers"
        \.id
        "model-pricing"
        HTTP.Query.form(DatadogContracts16.V2.Providers.ModelPricing.Request.ReplaceQuery.self)
        HTTP.Body.json(DatadogContracts16.V2.Providers.ModelPricing.Request.Replace.self)
    }
}

extension DatadogContracts16.V2.Providers.ModelPricing.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/providers"
        \.id
        "model-pricing"
        HTTP.Query.form(DatadogContracts16.V2.Providers.ModelPricing.Request.DeleteQuery.self)
    }
}

extension DatadogContracts16.V2.Providers.ModelPricing {
    public enum Request {}
}

extension DatadogContracts16.V2.Providers.ModelPricing.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var canonical: String

        public init(canonical: String) {
            self.canonical = canonical
        }
    }
}

extension DatadogContracts16.V2.Providers.ModelPricing.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form::Form.Coded {
        public var canonical: String

        public init(canonical: String) {
            self.canonical = canonical
        }
    }
}

extension DatadogContracts16.V2.Providers.ModelPricing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayModelPricingRequestData

        public init(data: Datadog.AiGatewayModelPricingRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts16.V2.Providers.ModelPricing.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var canonical: String

        public init(canonical: String) {
            self.canonical = canonical
        }
    }
}
