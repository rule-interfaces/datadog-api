public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_21
public import Datadog_Types_24

extension Datadog.Path.V2.IntegrationInterfaces.OpenaiModelInference {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces.OpenaiModelInference {
    public var accounts: Datadog.Path.V2.IntegrationInterfaces.OpenaiModelInference.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.IntegrationInterfaces.OpenaiModelInference.Accounts {
    public func list() async throws(Datadog.Failure) -> Datadog.OpenAIModelInferenceIntegrationAccountsResponse {
        try await self.contract.v2.integrationInterfaces.openaiModelInference.accounts.list()
    }

    public func create(data: Datadog.OpenAIModelInferenceIntegrationAccountCreateData) async throws(Datadog.Failure) -> Datadog.OpenAIModelInferenceIntegrationAccountResponse {
        try await self.contract.v2.integrationInterfaces.openaiModelInference.accounts.create(DatadogContracts11.V2.IntegrationInterfaces.OpenaiModelInference.Accounts.Request.Create(data: data))
    }
}
