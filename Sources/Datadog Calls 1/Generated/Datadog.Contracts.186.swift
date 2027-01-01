import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_10

extension Datadog.Path.V2.Cost.TagMetadata {
    public struct Months: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.TagMetadata {
    public var months: Datadog.Path.V2.Cost.TagMetadata.Months { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.TagMetadata.Months {
    public func list(filterProvider: String) async throws(Datadog.Failure) -> Datadog.CostTagMetadataMonthsResponse {
        try await self.contract.v2.cost.tagMetadata.months.list(DatadogContracts2.V2.Cost.TagMetadata.Months.Request.ListQuery(filterProvider: filterProvider))
    }
}
