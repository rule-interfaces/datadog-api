public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_21
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.OpenaiCompliance {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.OpenaiCompliance {
    public var accounts: Datadog.Path.V2.IntegrationInterfaces.OpenaiCompliance.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.IntegrationInterfaces.OpenaiCompliance.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.OpenAIComplianceIntegrationAccountsResponse { try await self.contract.v2.integrationInterfaces.openaiCompliance.accounts.list() }

    public func create(data: Datadog.OpenAIComplianceIntegrationAccountCreateData) async throws(Datadog.Failure) -> Datadog.OpenAIComplianceIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.openaiCompliance.accounts.create(DatadogContracts11.V2.IntegrationInterfaces.OpenaiCompliance.Accounts.Request.Create(data: data))
    }
}
