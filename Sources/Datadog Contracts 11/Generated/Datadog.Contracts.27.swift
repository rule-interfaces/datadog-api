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

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.OpenAIUsageAndCostsIntegrationAccountsResponse
            func create(
                _ request: DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.OpenAIUsageAndCostsIntegrationAccountResponse
            func get(accountId: String) async throws(Datadog.Failure) -> Datadog.OpenAIUsageAndCostsIntegrationAccountResponse
            func update(
                accountId: String,
                _ request: DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.OpenAIUsageAndCostsIntegrationAccountResponse
            func delete(accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts: HTTP.Interface {}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/openai-usage-and-costs/accounts"
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration-interfaces/openai-usage-and-costs/accounts"
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Request.Create.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/openai-usage-and-costs/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration-interfaces/openai-usage-and-costs/accounts"
        \.accountId
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Request.Update.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration-interfaces/openai-usage-and-costs/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts {
    public enum Request {}
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpenAIUsageAndCostsIntegrationAccountCreateData

        public init(data: Datadog.OpenAIUsageAndCostsIntegrationAccountCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpenAIUsageAndCostsIntegrationAccountUpdateData

        public init(data: Datadog.OpenAIUsageAndCostsIntegrationAccountUpdateData) {
            self.data = data
        }
    }
}
