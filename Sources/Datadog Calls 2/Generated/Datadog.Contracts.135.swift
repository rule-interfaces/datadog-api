public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_16
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.ClaudeCompliance {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.ClaudeCompliance {
    public var accounts: Datadog.Path.V2.IntegrationInterfaces.ClaudeCompliance.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.IntegrationInterfaces.ClaudeCompliance.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.ClaudeComplianceIntegrationAccountsResponse { try await self.contract.v2.integrationInterfaces.claudeCompliance.accounts.list() }

    public func create(data: Datadog.ClaudeComplianceIntegrationAccountCreateData) async throws(Datadog.Failure) -> Datadog.ClaudeComplianceIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.claudeCompliance.accounts.create(DatadogContracts11.V2.IntegrationInterfaces.ClaudeCompliance.Accounts.Request.Create(data: data))
    }
}
