import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_20

extension Datadog.Path.V2.Eudm {
    public struct Device: Sendable {
        package let contract: DatadogContracts.API
        package let deviceId: String
    }
}

extension Datadog.Path.V2.Eudm {
    public func device(_ deviceId: String) -> Datadog.Path.V2.Eudm.Device { .init(contract: contract, deviceId: deviceId) }
}

extension Datadog.Path.V2.Eudm.Device {
    public func get() async throws(Datadog.Failure) -> Datadog.DeviceDetails { try await self.contract.v2.eudm.devices.get(deviceId: self.deviceId) }
}
