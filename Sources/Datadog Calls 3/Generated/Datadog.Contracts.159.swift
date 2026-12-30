public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_17
public import Datadog_Types_21

extension Datadog.Path.V2.Ndm.Tags {
    public struct Device: Sendable {
        package let contract: DatadogContracts.API
        package let deviceId: String
    }
}

extension Datadog.Path.V2.Ndm.Tags {
    public func device(_ deviceId: String) -> Datadog.Path.V2.Ndm.Tags.Device { .init(contract: contract, deviceId: deviceId) }
}

extension Datadog.Path.V2.Ndm.Tags.Device {
    public func get() async throws(Datadog.Failure) -> Datadog.ListTagsResponse { try await self.contract.v2.ndm.tags.devices.get(deviceId: self.deviceId) }

    public func update(data: Datadog.ListTagsResponseData? = nil) async throws(Datadog.Failure) -> Datadog.ListTagsResponse {
        try await self.contract.v2.ndm.tags.devices.update(deviceId: self.deviceId, DatadogContracts15.V2.Ndm.Tags.Devices.Request.Update(data: data))
    }
}
