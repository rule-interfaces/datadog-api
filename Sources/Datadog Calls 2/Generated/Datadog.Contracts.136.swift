public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_16
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.ClaudeCompliance {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.ClaudeCompliance {
    public func account(_ accountId: String) -> Datadog.Path.V2.IntegrationInterfaces.ClaudeCompliance.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.IntegrationInterfaces.ClaudeCompliance.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.ClaudeComplianceIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.claudeCompliance.accounts.get(accountId: self.accountId)
    }

    public func update(data: Datadog.ClaudeComplianceIntegrationAccountUpdateData) async throws(Datadog.Failure) -> Datadog.ClaudeComplianceIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.claudeCompliance.accounts.update(
            accountId: self.accountId,
            DatadogContracts11.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrationInterfaces.claudeCompliance.accounts.delete(accountId: self.accountId) }
}
