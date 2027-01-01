import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.Cost {
    public struct AzureUcConfig: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost {
    public var azureUcConfig: Datadog.Path.V2.Cost.AzureUcConfig { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.AzureUcConfig {
    public func list() async throws(Datadog.Failure) -> Datadog.AzureUCConfigsResponse { try await self.contract.v2.cost.azureUcConfig.list() }

    public func create(data: Datadog.AzureUCConfigPostData) async throws(Datadog.Failure) -> Datadog.AzureUCConfigPairsResponse {
        try await self.contract.v2.cost.azureUcConfig.create(DatadogContracts2.V2.Cost.AzureUcConfig.Request.Create(data: data))
    }
}
