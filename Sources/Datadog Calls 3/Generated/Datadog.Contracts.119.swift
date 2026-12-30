public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_15

extension Datadog.Path.V2.Metrics.TagIndexingRules {
    public struct Order: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Metrics.TagIndexingRules {
    public var order: Datadog.Path.V2.Metrics.TagIndexingRules.Order { .init(contract: contract) }
}

extension Datadog.Path.V2.Metrics.TagIndexingRules.Order {
    public func create(data: Datadog.TagIndexingRuleOrderData) async throws(Datadog.Failure) {
        try await self.contract.v2.metrics.tagIndexingRules.order.create(DatadogContracts14.V2.Metrics.TagIndexingRules.Order.Request.Create(data: data))
    }
}
