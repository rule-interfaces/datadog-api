public import Datadog_Types
public import Datadog_Types_9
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
    public struct ModelValue: ModelValue.Interface, Sendable {
        public protocol Interface {
            func update(
                id: String,
                _ query: DatadogContracts16.V2.Providers.ModelValue.Request.UpdateQuery,
                _ request: DatadogContracts16.V2.Providers.ModelValue.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.AiGatewayModelCatalogEntryResponse
            func delete(id: String, _ query: DatadogContracts16.V2.Providers.ModelValue.Request.DeleteQuery) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.Providers.ModelValue: HTTP.Interface {}

extension DatadogContracts16.V2.Providers.ModelValue.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/providers"
        \.id
        "model"
        HTTP.Query.form(DatadogContracts16.V2.Providers.ModelValue.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts16.V2.Providers.ModelValue.Request.Update.self)
    }
}

extension DatadogContracts16.V2.Providers.ModelValue.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/providers"
        \.id
        "model"
        HTTP.Query.form(DatadogContracts16.V2.Providers.ModelValue.Request.DeleteQuery.self)
    }
}

extension DatadogContracts16.V2.Providers.ModelValue {
    public enum Request {}
}

extension DatadogContracts16.V2.Providers.ModelValue.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var canonical: String

        public init(canonical: String) {
            self.canonical = canonical
        }
    }
}

extension DatadogContracts16.V2.Providers.ModelValue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayModelUpdateData

        public init(data: Datadog.AiGatewayModelUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts16.V2.Providers.ModelValue.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var canonical: String

        public init(canonical: String) {
            self.canonical = canonical
        }
    }
}
