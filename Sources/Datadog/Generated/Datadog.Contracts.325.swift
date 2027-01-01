public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_15
public import Datadog_Types_19
public import Datadog_Types_8

extension Datadog.Path.V1.Synthetics {
    public struct PrivateLocation: Sendable {
        package let contract: DatadogContracts.API
        package let locationId: String
    }
}

extension Datadog.Path.V1.Synthetics {
    public func privateLocation(_ locationId: String) -> Datadog.Path.V1.Synthetics.PrivateLocation { .init(contract: contract, locationId: locationId) }
}

extension Datadog.Path.V1.Synthetics.PrivateLocation {
    public func get() async throws(Datadog.Failure) -> Datadog.SyntheticsPrivateLocation { try await self.contract.v1.synthetics.privateLocations.get(locationId: self.locationId) }

    public func replace(
        description: String,
        name: String,
        tags: [String],
        id: String? = nil,
        metadata: Datadog.SyntheticsPrivateLocationMetadata? = nil,
        secrets: Datadog.SyntheticsPrivateLocationSecrets? = nil
    ) async throws(Datadog.Failure) -> Datadog.SyntheticsPrivateLocation {
        try await self.contract.v1.synthetics.privateLocations.replace(
            locationId: self.locationId,
            DatadogContracts14.V1.Synthetics.PrivateLocations.Request.Replace(description: description, name: name, tags: tags, id: id, metadata: metadata, secrets: secrets)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v1.synthetics.privateLocations.delete(locationId: self.locationId) }
}
