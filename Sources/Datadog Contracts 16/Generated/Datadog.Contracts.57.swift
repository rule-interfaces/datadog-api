public import Datadog_Types
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts16.V2.Providers.Models {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ request: DatadogContracts16.V2.Providers.Models.Bulk.Request.Create) async throws(Datadog.Failure) -> Datadog.AiGatewayModelCatalogEntryListResponse
        }
    }
}

extension DatadogContracts16.V2.Providers.Models.Bulk: HTTP.Interface {}

extension DatadogContracts16.V2.Providers.Models.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/providers"
        \.id
        "models/bulk"
        HTTP.Body.json(DatadogContracts16.V2.Providers.Models.Bulk.Request.Create.self)
    }
}

extension DatadogContracts16.V2.Providers.Models.Bulk {
    public enum Request {}
}

extension DatadogContracts16.V2.Providers.Models.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayModelsBulkCreateData

        public init(data: Datadog.AiGatewayModelsBulkCreateData) {
            self.data = data
        }
    }
}
