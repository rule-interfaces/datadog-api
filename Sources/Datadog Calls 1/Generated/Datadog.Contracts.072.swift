import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_17

extension Datadog.Path.V2.AppBuilder.Blueprints {
    public struct Slug: Sendable {
        package let contract: DatadogContracts.API
        package let slugs: String
    }
}

extension Datadog.Path.V2.AppBuilder.Blueprints {
    public func slug(_ slugs: String) -> Datadog.Path.V2.AppBuilder.Blueprints.Slug { .init(contract: contract, slugs: slugs) }
}

extension Datadog.Path.V2.AppBuilder.Blueprints.Slug {
    public func get() async throws(Datadog.Failure) -> Datadog.GetBlueprintsResponse { try await self.contract.v2.appBuilder.blueprints.slugs.get(slugs: self.slugs) }
}
