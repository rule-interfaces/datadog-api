public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_17

extension Datadog.Path.V2.Ndm {
    public struct Device: Sendable {
        package let contract: DatadogContracts.API
        package let deviceId: String
    }
}

extension Datadog.Path.V2.Ndm {
    public func device(_ deviceId: String) -> Datadog.Path.V2.Ndm.Device { .init(contract: contract, deviceId: deviceId) }
}

extension Datadog.Path.V2.Ndm.Device {
    public func get() async throws(Datadog.Failure) -> Datadog.GetDeviceResponse { try await self.contract.v2.ndm.devices.get(deviceId: self.deviceId) }
}
