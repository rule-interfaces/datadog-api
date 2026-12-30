import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_20

extension Datadog.Path.V2.Cost.GcpUcConfig {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let cloudAccountId: Int64
    }
}

extension Datadog.Path.V2.Cost.GcpUcConfig {
    public func callAsFunction(_ cloudAccountId: Int64) -> Datadog.Path.V2.Cost.GcpUcConfig.Item { .init(contract: contract, cloudAccountId: cloudAccountId) }
}

extension Datadog.Path.V2.Cost.GcpUcConfig.Item {
    public func get() async throws(Datadog.Failure) -> Datadog.GcpUcConfigResponse { try await self.contract.v2.cost.gcpUcConfig.get(cloudAccountId: self.cloudAccountId) }

    public func update(data: Datadog.GCPUsageCostConfigPatchData) async throws(Datadog.Failure) -> Datadog.GCPUsageCostConfigResponse {
        try await self.contract.v2.cost.gcpUcConfig.update(cloudAccountId: self.cloudAccountId, DatadogContracts6.V2.Cost.GcpUcConfig.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.cost.gcpUcConfig.delete(cloudAccountId: self.cloudAccountId) }
}
