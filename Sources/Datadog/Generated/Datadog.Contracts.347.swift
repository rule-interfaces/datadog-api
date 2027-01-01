public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_3

extension Datadog.Path.V1 {
    public struct HostStep: Sendable {
        package let contract: DatadogContracts.API
        package let hostName: String
    }
}

extension Datadog.Path.V1 {
    public func host(_ hostName: String) -> Datadog.Path.V1.HostStep { .init(contract: contract, hostName: hostName) }
}

extension Datadog.Path.V1.HostStep {
    public func mute(end: Int64? = nil, message: String? = nil, override: Bool? = nil) async throws(Datadog.Failure) -> Datadog.HostMuteResponse {
        try await self.contract.v1.host.mute(hostName: self.hostName, DatadogContracts14.V1.Host.Request.Mute(end: end, message: message, override: override))
    }

    public func unmute() async throws(Datadog.Failure) -> Datadog.HostMuteResponse { try await self.contract.v1.host.unmute(hostName: self.hostName) }
}
