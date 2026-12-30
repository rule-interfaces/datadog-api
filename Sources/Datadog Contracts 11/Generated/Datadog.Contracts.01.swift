public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.AnthropicUsageAndCostsIntegrationAccountsResponse
            func create(
                _ request: DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.AnthropicUsageAndCostsIntegrationAccountResponse
            func get(accountId: String) async throws(Datadog.Failure) -> Datadog.AnthropicUsageAndCostsIntegrationAccountResponse
            func update(
                accountId: String,
                _ request: DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.AnthropicUsageAndCostsIntegrationAccountResponse
            func delete(accountId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts: HTTP.Interface {}

extension DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/anthropic-usage-and-costs/accounts"
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration-interfaces/anthropic-usage-and-costs/accounts"
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Request.Create.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration-interfaces/anthropic-usage-and-costs/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration-interfaces/anthropic-usage-and-costs/accounts"
        \.accountId
        HTTP.Body.json(DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Request.Update.self)
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration-interfaces/anthropic-usage-and-costs/accounts"
        \.accountId
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts {
    public enum Request {}
}

extension DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AnthropicUsageAndCostsIntegrationAccountCreateData

        public init(data: Datadog.AnthropicUsageAndCostsIntegrationAccountCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AnthropicUsageAndCostsIntegrationAccountUpdateData

        public init(data: Datadog.AnthropicUsageAndCostsIntegrationAccountUpdateData) {
            self.data = data
        }
    }
}
