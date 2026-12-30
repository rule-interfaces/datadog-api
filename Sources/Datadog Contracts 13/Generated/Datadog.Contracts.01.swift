public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.Integrations.Cloudflare {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.CloudflareAccountsResponse
            func create(_ request: DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Request.Create) async throws(Datadog.Failure) -> Datadog.CloudflareAccountResponse
            func get(accountId: String) async throws(Datadog.Failure) -> Datadog.CloudflareAccountResponse
            func update(accountId: String, _ request: DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Request.Update) async throws(Datadog.Failure) -> Datadog.CloudflareAccountResponse
            func delete(accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.Integrations.Cloudflare.Accounts: HTTP.Interface {}

extension DatadogContracts13.V2.Integrations.Cloudflare.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integrations/cloudflare/accounts"
    }
}

extension DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integrations/cloudflare/accounts"
        HTTP.Body.json(DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Request.Create.self)
    }
}

extension DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integrations/cloudflare/accounts"
        \.accountId
    }
}

extension DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integrations/cloudflare/accounts"
        \.accountId
        HTTP.Body.json(DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Request.Update.self)
    }
}

extension DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integrations/cloudflare/accounts"
        \.accountId
    }
}

extension DatadogContracts13.V2.Integrations.Cloudflare.Accounts {
    public enum Request {}
}

extension DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CloudflareAccountCreateRequestData

        public init(data: Datadog.CloudflareAccountCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CloudflareAccountUpdateRequestData

        public init(data: Datadog.CloudflareAccountUpdateRequestData) {
            self.data = data
        }
    }
}
