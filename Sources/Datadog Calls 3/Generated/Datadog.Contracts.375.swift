public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_6

extension Datadog.Path.V2.Tags.Enrichment {
    public struct Reorder: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Tags.Enrichment {
    public var reorder: Datadog.Path.V2.Tags.Enrichment.Reorder { .init(contract: contract) }
}

extension Datadog.Path.V2.Tags.Enrichment.Reorder {
    public func callAsFunction(data: [Datadog.ReorderRulesetResourceData]) async throws(Datadog.Failure) {
        try await self.contract.v2.tags.enrichment.reorder(DatadogContracts12.V2.Tags.Enrichment.Reorder.RequestValues.CallAsFunction(data: data))
    }
}
