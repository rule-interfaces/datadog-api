public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_22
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

extension DatadogContracts16.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            var deletion: DatadogContracts16.V2.Providers.Deletion { get }
            var modelValue: DatadogContracts16.V2.Providers.ModelValue { get }
            var modelPricing: DatadogContracts16.V2.Providers.ModelPricing { get }
            var models: DatadogContracts16.V2.Providers.Models { get }
            func list() async throws(Datadog.Failure) -> Datadog.AiGatewayProviderListResponse
            func create(_ request: DatadogContracts16.V2.Providers.Request.Create) async throws(Datadog.Failure) -> Datadog.AiGatewayProviderResponse
            func get(id: String) async throws(Datadog.Failure) -> Datadog.AiGatewayProviderResponse
            func update(id: String, _ request: DatadogContracts16.V2.Providers.Request.Update) async throws(Datadog.Failure) -> Datadog.AiGatewayProviderResponse
            func delete(id: String, _ query: DatadogContracts16.V2.Providers.Request.DeleteQuery) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts16.V2.Providers: HTTP.Interface {}

extension DatadogContracts16.V2.Providers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/providers"
    }
}

extension DatadogContracts16.V2.Providers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/providers"
        HTTP.Body.json(DatadogContracts16.V2.Providers.Request.Create.self)
    }
}

extension DatadogContracts16.V2.Providers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/providers"
        \.id
    }
}

extension DatadogContracts16.V2.Providers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/providers"
        \.id
        HTTP.Body.json(DatadogContracts16.V2.Providers.Request.Update.self)
    }
}

extension DatadogContracts16.V2.Providers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/providers"
        \.id
        HTTP.Query.form(DatadogContracts16.V2.Providers.Request.DeleteQuery.self)
    }
}

extension DatadogContracts16.V2.Providers {
    public enum Request {}
}

extension DatadogContracts16.V2.Providers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayProviderCreateData

        public init(data: Datadog.AiGatewayProviderCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts16.V2.Providers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayProviderUpdateData

        public init(data: Datadog.AiGatewayProviderUpdateData) {
            self.data = data
        }
    }
}

extension DatadogContracts16.V2.Providers.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}
