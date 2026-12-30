public import Datadog_Calls_1
import Datadog_Contracts_23

extension Datadog.Path.V1.Synthetics.Settings {
    public struct DefaultLocations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Synthetics.Settings {
    public var defaultLocations: Datadog.Path.V1.Synthetics.Settings.DefaultLocations { .init(contract: contract) }
}

extension Datadog.Path.V1.Synthetics.Settings.DefaultLocations {
    public func list() async throws(Datadog.Failure) -> [String] { try await self.contract.v1.synthetics.settings.defaultLocations.list() }
}
