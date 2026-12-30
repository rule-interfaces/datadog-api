import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.Cost.AwsCurConfig {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let cloudAccountId: Int64
    }
}

extension Datadog.Path.V2.Cost.AwsCurConfig {
    public func callAsFunction(_ cloudAccountId: Int64) -> Datadog.Path.V2.Cost.AwsCurConfig.Item { .init(contract: contract, cloudAccountId: cloudAccountId) }
}

extension Datadog.Path.V2.Cost.AwsCurConfig.Item {
    public func get() async throws(Datadog.Failure) -> Datadog.AwsCurConfigResponse { try await self.contract.v2.cost.awsCurConfig.get(cloudAccountId: self.cloudAccountId) }

    public func update(data: Datadog.AwsCURConfigPatchData) async throws(Datadog.Failure) -> Datadog.AwsCURConfigsResponse {
        try await self.contract.v2.cost.awsCurConfig.update(cloudAccountId: self.cloudAccountId, DatadogContracts6.V2.Cost.AwsCurConfig.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.cost.awsCurConfig.delete(cloudAccountId: self.cloudAccountId) }
}
