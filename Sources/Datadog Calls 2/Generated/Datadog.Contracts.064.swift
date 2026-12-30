public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_15
public import Datadog_Types_24

extension Datadog.Path.V2.Governance {
    public struct TagRule: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
    }
}

extension Datadog.Path.V2.Governance {
    public func tagRule(_ ruleId: String) -> Datadog.Path.V2.Governance.TagRule { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.Governance.TagRule {
    public func get(include: String? = nil, tsStart: Int64? = nil, tsEnd: Int64? = nil) async throws(Datadog.Failure) -> Datadog.TagRuleResponse {
        try await self.contract.v2.governance.tagRules.get(ruleId: self.ruleId, DatadogContracts9.V2.Governance.TagRules.Request.GetQuery(include: include, tsStart: tsStart, tsEnd: tsEnd))
    }

    public func update(data: Datadog.TagRuleUpdateData) async throws(Datadog.Failure) -> Datadog.TagRuleResponse {
        try await self.contract.v2.governance.tagRules.update(ruleId: self.ruleId, DatadogContracts9.V2.Governance.TagRules.Request.Update(data: data))
    }

    public func delete(hardDelete: Bool? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.governance.tagRules.delete(ruleId: self.ruleId, DatadogContracts9.V2.Governance.TagRules.Request.DeleteQuery(hardDelete: hardDelete))
    }
}
