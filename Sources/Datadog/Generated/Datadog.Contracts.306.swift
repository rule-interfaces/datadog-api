public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_15

extension Datadog.Path.V1.Synthetics {
    public struct Locations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Synthetics {
    public var locations: Datadog.Path.V1.Synthetics.Locations { .init(contract: contract) }
}

extension Datadog.Path.V1.Synthetics.Locations {
    public func list() async throws(Datadog.Failure) -> Datadog.SyntheticsLocations { try await self.contract.v1.synthetics.locations.list() }
}
