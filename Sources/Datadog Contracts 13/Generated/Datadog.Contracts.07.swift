public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_17
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.Integrations.Fastly {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var services: DatadogContracts13.V2.Integrations.Fastly.Accounts.Services { get }
            func list() async throws(Datadog.Failure) -> Datadog.FastlyAccountsResponse
            func create(_ request: DatadogContracts13.V2.Integrations.Fastly.Accounts.Request.Create) async throws(Datadog.Failure) -> Datadog.FastlyAccountResponse
            func get(accountId: String) async throws(Datadog.Failure) -> Datadog.FastlyAccountResponse
            func update(accountId: String, _ request: DatadogContracts13.V2.Integrations.Fastly.Accounts.Request.Update) async throws(Datadog.Failure) -> Datadog.FastlyAccountResponse
            func delete(accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.Integrations.Fastly.Accounts: HTTP.Interface {}

extension DatadogContracts13.V2.Integrations.Fastly.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integrations/fastly/accounts"
    }
}

extension DatadogContracts13.V2.Integrations.Fastly.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integrations/fastly/accounts"
        HTTP.Body.json(DatadogContracts13.V2.Integrations.Fastly.Accounts.Request.Create.self)
    }
}

extension DatadogContracts13.V2.Integrations.Fastly.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integrations/fastly/accounts"
        \.accountId
    }
}

extension DatadogContracts13.V2.Integrations.Fastly.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integrations/fastly/accounts"
        \.accountId
        HTTP.Body.json(DatadogContracts13.V2.Integrations.Fastly.Accounts.Request.Update.self)
    }
}

extension DatadogContracts13.V2.Integrations.Fastly.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integrations/fastly/accounts"
        \.accountId
    }
}

extension DatadogContracts13.V2.Integrations.Fastly.Accounts {
    public enum Request {}
}

extension DatadogContracts13.V2.Integrations.Fastly.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FastlyAccountCreateRequestData

        public init(data: Datadog.FastlyAccountCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.Integrations.Fastly.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FastlyAccountUpdateRequestData

        public init(data: Datadog.FastlyAccountUpdateRequestData) {
            self.data = data
        }
    }
}
