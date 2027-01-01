public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_15
public import Datadog_Types_22
public import Datadog_Types_8

extension Datadog.Path.V1.Synthetics {
    public struct PrivateLocations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Synthetics {
    public var privateLocations: Datadog.Path.V1.Synthetics.PrivateLocations { .init(contract: contract) }
}

extension Datadog.Path.V1.Synthetics.PrivateLocations {
    public func create(
        description: String,
        name: String,
        tags: [String],
        id: String? = nil,
        metadata: Datadog.SyntheticsPrivateLocationMetadata? = nil,
        secrets: Datadog.SyntheticsPrivateLocationSecrets? = nil
    ) async throws(Datadog.Failure) -> Datadog.SyntheticsPrivateLocationCreationResponse {
        try await self.contract.v1.synthetics.privateLocations.create(
            DatadogContracts14.V1.Synthetics.PrivateLocations.Request.Create(description: description, name: name, tags: tags, id: id, metadata: metadata, secrets: secrets)
        )
    }
}
