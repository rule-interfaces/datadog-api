import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_9

extension Datadog.Path.V2.AppBuilder {
    public struct Tags: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.AppBuilder {
    public var tags: Datadog.Path.V2.AppBuilder.Tags { .init(contract: contract) }
}

extension Datadog.Path.V2.AppBuilder.Tags {
    public func list() async throws(Datadog.Failure) -> Datadog.AppBuilderListTagsResponse { try await self.contract.v2.appBuilder.tags.list() }
}
