import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_17

extension Datadog.Path.V2.AppBuilder.Blueprints {
    public struct Integration: Sendable {
        package let contract: DatadogContracts.API
        package let integrationId: String
    }
}

extension Datadog.Path.V2.AppBuilder.Blueprints {
    public func integration(_ integrationId: String) -> Datadog.Path.V2.AppBuilder.Blueprints.Integration { .init(contract: contract, integrationId: integrationId) }
}

extension Datadog.Path.V2.AppBuilder.Blueprints.Integration {
    public func get() async throws(Datadog.Failure) -> Datadog.GetBlueprintsResponse { try await self.contract.v2.appBuilder.blueprints.integrationId.get(integrationId: self.integrationId) }
}
