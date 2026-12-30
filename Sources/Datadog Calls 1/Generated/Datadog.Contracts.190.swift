import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_20

extension Datadog.Path.V2.Cost {
    public struct GcpUcConfig: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost {
    public var gcpUcConfig: Datadog.Path.V2.Cost.GcpUcConfig { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.GcpUcConfig {
    public func list() async throws(Datadog.Failure) -> Datadog.GCPUsageCostConfigsResponse { try await self.contract.v2.cost.gcpUcConfig.list() }

    public func create(data: Datadog.GCPUsageCostConfigPostData) async throws(Datadog.Failure) -> Datadog.GCPUsageCostConfigResponse {
        try await self.contract.v2.cost.gcpUcConfig.create(DatadogContracts6.V2.Cost.GcpUcConfig.Request.Create(data: data))
    }
}
