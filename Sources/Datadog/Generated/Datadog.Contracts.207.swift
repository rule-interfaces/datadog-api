public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_15
public import Datadog_Types_20

extension Datadog.Path.V2.WebIntegration {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
        package let integrationName: String
    }
}

extension Datadog.Path.V2.WebIntegration {
    public var accounts: Datadog.Path.V2.WebIntegration.Accounts { .init(contract: contract, integrationName: integrationName) }
}

extension Datadog.Path.V2.WebIntegration.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.WebIntegrationAccountsResponse { try await self.contract.v2.webIntegrations.accounts.list(integrationName: self.integrationName) }

    public func create(data: Datadog.WebIntegrationAccountCreateRequestData) async throws(Datadog.Failure) -> Datadog.WebIntegrationAccountResponse {
        try await self.contract.v2.webIntegrations.accounts.create(integrationName: self.integrationName, DatadogContracts13.V2.WebIntegrations.Accounts.Request.Create(data: data))
    }
}
