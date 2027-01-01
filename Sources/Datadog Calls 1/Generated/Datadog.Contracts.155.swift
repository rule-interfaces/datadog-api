import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_22
public import Datadog_Types_9

extension Datadog.Path.V2.Cost.AzureUcConfig {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let cloudAccountId: Int64
    }
}

extension Datadog.Path.V2.Cost.AzureUcConfig {
    public func callAsFunction(_ cloudAccountId: Int64) -> Datadog.Path.V2.Cost.AzureUcConfig.Item { .init(contract: contract, cloudAccountId: cloudAccountId) }
}

extension Datadog.Path.V2.Cost.AzureUcConfig.Item {
    public func get() async throws(Datadog.Failure) -> Datadog.UCConfigPair { try await self.contract.v2.cost.azureUcConfig.get(cloudAccountId: self.cloudAccountId) }

    public func update(data: Datadog.AzureUCConfigPatchData) async throws(Datadog.Failure) -> Datadog.AzureUCConfigPairsResponse {
        try await self.contract.v2.cost.azureUcConfig.update(cloudAccountId: self.cloudAccountId, DatadogContracts2.V2.Cost.AzureUcConfig.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.cost.azureUcConfig.delete(cloudAccountId: self.cloudAccountId) }
}
