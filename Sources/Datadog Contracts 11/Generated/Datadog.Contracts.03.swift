public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.AzureOpenAIIntegrationAccountsResponse
            func create(_ request: DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Request.Create) async throws(Datadog.Failure) -> Datadog.AzureOpenAIIntegrationAccountResponse
            func get(accountId: String) async throws(Datadog.Failure) -> Datadog.AzureOpenAIIntegrationAccountResponse
            func update(
                accountId: String,
                _ request: DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.AzureOpenAIIntegrationAccountResponse
            func delete(accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts: HTTP.Interface {}

extension DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/azure-openai/accounts"
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration-interfaces/azure-openai/accounts"
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Request.Create.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/azure-openai/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration-interfaces/azure-openai/accounts"
        \.accountId
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Request.Update.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration-interfaces/azure-openai/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts {
    public enum Request {}
}

extension DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AzureOpenAIIntegrationAccountCreateData

        public init(data: Datadog.AzureOpenAIIntegrationAccountCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.AzureOpenai.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AzureOpenAIIntegrationAccountUpdateData

        public init(data: Datadog.AzureOpenAIIntegrationAccountUpdateData) {
            self.data = data
        }
    }
}
