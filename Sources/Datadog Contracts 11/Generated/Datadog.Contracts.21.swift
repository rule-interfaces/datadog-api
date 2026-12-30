public import Datadog_Types
public import Datadog_Types_21
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.OpenAICodexIntegrationAccountsResponse
            func create(_ request: DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Request.Create) async throws(Datadog.Failure) -> Datadog.OpenAICodexIntegrationAccountResponse
            func get(accountId: String) async throws(Datadog.Failure) -> Datadog.OpenAICodexIntegrationAccountResponse
            func update(
                accountId: String,
                _ request: DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.OpenAICodexIntegrationAccountResponse
            func delete(accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts: HTTP.Interface {}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/openai-codex/accounts"
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration-interfaces/openai-codex/accounts"
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Request.Create.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/openai-codex/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration-interfaces/openai-codex/accounts"
        \.accountId
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Request.Update.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration-interfaces/openai-codex/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts {
    public enum Request {}
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpenAICodexIntegrationAccountCreateData

        public init(data: Datadog.OpenAICodexIntegrationAccountCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpenAICodexIntegrationAccountUpdateData

        public init(data: Datadog.OpenAICodexIntegrationAccountUpdateData) {
            self.data = data
        }
    }
}
