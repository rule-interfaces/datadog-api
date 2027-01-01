public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_23

extension Datadog.Path.V2.StaticAnalysis {
    public struct Ruleset: Sendable {
        package let contract: DatadogContracts.API
        package let rulesetName: String
    }
}

extension Datadog.Path.V2.StaticAnalysis {
    public func ruleset(_ rulesetName: String) -> Datadog.Path.V2.StaticAnalysis.Ruleset { .init(contract: contract, rulesetName: rulesetName) }
}

extension Datadog.Path.V2.StaticAnalysis.Ruleset {
    public func get(includeTests: Bool? = nil, includeTestingRules: Bool? = nil) async throws(Datadog.Failure) -> Datadog.SastRulesetResponse {
        try await self.contract.v2.staticAnalysis.rulesets.get(
            rulesetName: self.rulesetName,
            DatadogContracts12.V2.StaticAnalysis.Rulesets.Request.GetQuery(includeTests: includeTests, includeTestingRules: includeTestingRules)
        )
    }
}
