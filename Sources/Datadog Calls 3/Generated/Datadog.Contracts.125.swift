public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_24

extension Datadog.Path.V2.Metrics {
    public struct TagIndexingRule: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Metrics {
    public func tagIndexingRule(_ id: String) -> Datadog.Path.V2.Metrics.TagIndexingRule { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Metrics.TagIndexingRule {
    public func get() async throws(Datadog.Failure) -> Datadog.TagIndexingRuleResponse { try await self.contract.v2.metrics.tagIndexingRules.get(id: self.id) }

    public func update(data: Datadog.TagIndexingRuleUpdateData) async throws(Datadog.Failure) -> Datadog.TagIndexingRuleResponse {
        try await self.contract.v2.metrics.tagIndexingRules.update(id: self.id, DatadogContracts14.V2.Metrics.TagIndexingRules.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.metrics.tagIndexingRules.delete(id: self.id) }
}
