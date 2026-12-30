public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.Integrations.Fastly.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Datadog.Failure) -> Datadog.FastlyServicesResponse
            func create(accountId: String, _ request: DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Request.Create) async throws(Datadog.Failure) -> Datadog.FastlyServiceResponse
            func get(accountId: String, serviceId: String) async throws(Datadog.Failure) -> Datadog.FastlyServiceResponse
            func update(
                accountId: String,
                serviceId: String,
                _ request: DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.FastlyServiceResponse
            func delete(accountId: String, serviceId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.Integrations.Fastly.Accounts.Services: HTTP.Interface {}

extension DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integrations/fastly/accounts"
        \.accountId
        "services"
    }
}

extension DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integrations/fastly/accounts"
        \.accountId
        "services"
        HTTP.Body.json(DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Request.Create.self)
    }
}

extension DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integrations/fastly/accounts"
        \.accountId
        "services"
        \.serviceId
    }
}

extension DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integrations/fastly/accounts"
        \.accountId
        "services"
        \.serviceId
        HTTP.Body.json(DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Request.Update.self)
    }
}

extension DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integrations/fastly/accounts"
        \.accountId
        "services"
        \.serviceId
    }
}

extension DatadogContracts13.V2.Integrations.Fastly.Accounts.Services {
    public enum Request {}
}

extension DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FastlyServiceData

        public init(data: Datadog.FastlyServiceData) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FastlyServiceData

        public init(data: Datadog.FastlyServiceData) {
            self.data = data
        }
    }
}
