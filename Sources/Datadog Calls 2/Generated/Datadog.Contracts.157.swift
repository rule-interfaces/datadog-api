public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_21
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.OpenaiCodex {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.OpenaiCodex {
    public func account(_ accountId: String) -> Datadog.Path.V2.IntegrationInterfaces.OpenaiCodex.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.IntegrationInterfaces.OpenaiCodex.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.OpenAICodexIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.openaiCodex.accounts.get(accountId: self.accountId)
    }

    public func update(data: Datadog.OpenAICodexIntegrationAccountUpdateData) async throws(Datadog.Failure) -> Datadog.OpenAICodexIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.openaiCodex.accounts.update(
            accountId: self.accountId,
            DatadogContracts11.V2.IntegrationInterfaces.OpenaiCodex.Accounts.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrationInterfaces.openaiCodex.accounts.delete(accountId: self.accountId) }
}
