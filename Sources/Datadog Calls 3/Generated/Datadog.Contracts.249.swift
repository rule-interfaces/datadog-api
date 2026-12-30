public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_16

extension Datadog.Path.V2 {
    public struct ProviderModels: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var providerModels: Datadog.Path.V2.ProviderModels { .init(contract: contract) }
}

extension Datadog.Path.V2.ProviderModels {
    public func list(
        integrationType: String,
        integrationAccountId: String,
        projectId: String? = nil,
        location: String? = nil,
        bedrockRegion: String? = nil,
        foundryResourceId: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.AiGatewayDiscoveredModelListResponse {
        try await self.contract.v2.providerModels.list(
            DatadogContracts16.V2.ProviderModels.Request.ListQuery(
                integrationType: integrationType,
                integrationAccountId: integrationAccountId,
                projectId: projectId,
                location: location,
                bedrockRegion: bedrockRegion,
                foundryResourceId: foundryResourceId
            )
        )
    }
}
