public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_22
public import Datadog_Types_9

extension Datadog.Path.V2.StaticAnalysis.Ai {
    public struct Rulesets: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysis.Ai {
    public var rulesets: Datadog.Path.V2.StaticAnalysis.Ai.Rulesets { .init(contract: contract) }
}

extension Datadog.Path.V2.StaticAnalysis.Ai.Rulesets {
    public func list(pageOffset: Int64? = nil, pageLimit: Int64? = nil) async throws(Datadog.Failure) -> Datadog.AiCustomRulesetsResponse {
        try await self.contract.v2.staticAnalysis.ai.rulesets.list(DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Request.ListQuery(pageOffset: pageOffset, pageLimit: pageLimit))
    }

    public func create(data: Datadog.AiCustomRulesetRequestData? = nil) async throws(Datadog.Failure) -> Datadog.AiCustomRulesetResponse {
        try await self.contract.v2.staticAnalysis.ai.rulesets.create(DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Request.Create(data: data))
    }
}
