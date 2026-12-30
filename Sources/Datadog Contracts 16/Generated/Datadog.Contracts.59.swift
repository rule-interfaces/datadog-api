public import Datadog_Types
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts16.V2.Providers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            var bulk: DatadogContracts16.V2.Providers.Models.Bulk { get }
            var pricing: DatadogContracts16.V2.Providers.Models.Pricing { get }
            func list(id: String) async throws(Datadog.Failure) -> Datadog.AiGatewayModelCatalogEntryListResponse
            func create(id: String, _ request: DatadogContracts16.V2.Providers.Models.Request.Create) async throws(Datadog.Failure) -> Datadog.AiGatewayModelCatalogEntryResponse
            func update(id: String, canonical: String, _ request: DatadogContracts16.V2.Providers.Models.Request.Update) async throws(Datadog.Failure) -> Datadog.AiGatewayModelCatalogEntryResponse
            func delete(id: String, canonical: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.Providers.Models: HTTP.Interface {}

extension DatadogContracts16.V2.Providers.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/providers"
        \.id
        "models"
    }
}

extension DatadogContracts16.V2.Providers.Models.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/providers"
        \.id
        "models"
        HTTP.Body.json(DatadogContracts16.V2.Providers.Models.Request.Create.self)
    }
}

extension DatadogContracts16.V2.Providers.Models.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/providers"
        \.id
        "models"
        \.canonical
        HTTP.Body.json(DatadogContracts16.V2.Providers.Models.Request.Update.self)
    }
}

extension DatadogContracts16.V2.Providers.Models.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/providers"
        \.id
        "models"
        \.canonical
    }
}

extension DatadogContracts16.V2.Providers.Models {
    public enum Request {}
}

extension DatadogContracts16.V2.Providers.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayModelCreateData

        public init(data: Datadog.AiGatewayModelCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts16.V2.Providers.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayModelUpdateData

        public init(data: Datadog.AiGatewayModelUpdateData) {
            self.data = data
        }
    }
}
