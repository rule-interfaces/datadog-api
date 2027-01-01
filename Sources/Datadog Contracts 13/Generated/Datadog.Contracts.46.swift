public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.WebIntegrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list(integrationName: String) async throws(Datadog.Failure) -> Datadog.WebIntegrationAccountsResponse
            func create(integrationName: String, _ request: DatadogContracts13.V2.WebIntegrations.Accounts.Request.Create) async throws(Datadog.Failure) -> Datadog.WebIntegrationAccountResponse
            func get(integrationName: String, accountId: String) async throws(Datadog.Failure) -> Datadog.WebIntegrationAccountResponse
            func update(
                integrationName: String,
                accountId: String,
                _ request: DatadogContracts13.V2.WebIntegrations.Accounts.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.WebIntegrationAccountResponse
            func delete(integrationName: String, accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.WebIntegrations.Accounts: HTTP.Interface {}

extension DatadogContracts13.V2.WebIntegrations.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/web-integrations"
        \.integrationName
        "accounts"
    }
}

extension DatadogContracts13.V2.WebIntegrations.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/web-integrations"
        \.integrationName
        "accounts"
        HTTP.Body.json(DatadogContracts13.V2.WebIntegrations.Accounts.Request.Create.self)
    }
}

extension DatadogContracts13.V2.WebIntegrations.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/web-integrations"
        \.integrationName
        "accounts"
        \.accountId
    }
}

extension DatadogContracts13.V2.WebIntegrations.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/web-integrations"
        \.integrationName
        "accounts"
        \.accountId
        HTTP.Body.json(DatadogContracts13.V2.WebIntegrations.Accounts.Request.Update.self)
    }
}

extension DatadogContracts13.V2.WebIntegrations.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/web-integrations"
        \.integrationName
        "accounts"
        \.accountId
    }
}

extension DatadogContracts13.V2.WebIntegrations.Accounts {
    public enum Request {}
}

extension DatadogContracts13.V2.WebIntegrations.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.WebIntegrationAccountCreateRequestData

        public init(data: Datadog.WebIntegrationAccountCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.WebIntegrations.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.WebIntegrationAccountUpdateRequestData

        public init(data: Datadog.WebIntegrationAccountUpdateRequestData) {
            self.data = data
        }
    }
}
