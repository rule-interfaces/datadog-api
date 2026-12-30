public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_21
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.OpenaiAuditLogs {
    public struct Account: Sendable {
        package let contract: DatadogContracts.API
        package let accountId: String
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.OpenaiAuditLogs {
    public func account(_ accountId: String) -> Datadog.Path.V2.IntegrationInterfaces.OpenaiAuditLogs.Account { .init(contract: contract, accountId: accountId) }
}

extension Datadog.Path.V2.IntegrationInterfaces.OpenaiAuditLogs.Account {
    public func get() async throws(Datadog.Failure) -> Datadog.OpenAIAuditLogsIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.openaiAuditLogs.accounts.get(accountId: self.accountId)
    }

    public func update(data: Datadog.OpenAIAuditLogsIntegrationAccountUpdateData) async throws(Datadog.Failure) -> Datadog.OpenAIAuditLogsIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.openaiAuditLogs.accounts.update(
            accountId: self.accountId,
            DatadogContracts11.V2.IntegrationInterfaces.OpenaiAuditLogs.Accounts.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integrationInterfaces.openaiAuditLogs.accounts.delete(accountId: self.accountId) }
}
