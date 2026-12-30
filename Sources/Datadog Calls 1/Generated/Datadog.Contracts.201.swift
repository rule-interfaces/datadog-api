import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_10

extension Datadog.Path.V2.Cost.TagMetadata {
    public struct Orchestrators: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.TagMetadata {
    public var orchestrators: Datadog.Path.V2.Cost.TagMetadata.Orchestrators { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.TagMetadata.Orchestrators {
    public func list(filterMonth: String, filterProvider: String? = nil) async throws(Datadog.Failure) -> Datadog.CostOrchestratorsResponse {
        try await self.contract.v2.cost.tagMetadata.orchestrators.list(DatadogContracts6.V2.Cost.TagMetadata.Orchestrators.Request.ListQuery(filterMonth: filterMonth, filterProvider: filterProvider))
    }
}
