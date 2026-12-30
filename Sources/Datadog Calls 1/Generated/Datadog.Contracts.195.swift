import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_16

extension Datadog.Path.V2.Cost {
    public struct TagDescriptions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost {
    public var tagDescriptions: Datadog.Path.V2.Cost.TagDescriptions { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.TagDescriptions {
    public func list(filterCloud: String? = nil) async throws(Datadog.Failure) -> Datadog.CostTagDescriptionsResponse {
        try await self.contract.v2.cost.tagDescriptions.list(DatadogContracts6.V2.Cost.TagDescriptions.Request.ListQuery(filterCloud: filterCloud))
    }
}
