import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_19

extension Datadog.Path.V2.Cloudinventoryservice {
    public struct Syncconfigs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cloudinventoryservice {
    public var syncconfigs: Datadog.Path.V2.Cloudinventoryservice.Syncconfigs { .init(contract: contract) }
}

extension Datadog.Path.V2.Cloudinventoryservice.Syncconfigs {
    public func update(data: Datadog.UpsertCloudInventorySyncConfigRequestData) async throws(Datadog.Failure) -> Datadog.CloudInventorySyncConfigResponse {
        try await self.contract.v2.cloudinventoryservice.syncconfigs.update(DatadogContracts2.V2.Cloudinventoryservice.Syncconfigs.Request.Update(data: data))
    }
}
