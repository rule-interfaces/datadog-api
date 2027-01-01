public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_10
public import Datadog_Types_23

extension Datadog.Path.V2.StaticAnalysis.Custom.Ruleset {
    public struct Rules: Sendable {
        package let contract: DatadogContracts.API
        package let rulesetName: String
    }
}

extension Datadog.Path.V2.StaticAnalysis.Custom.Ruleset {
    public var rules: Datadog.Path.V2.StaticAnalysis.Custom.Ruleset.Rules { .init(contract: contract, rulesetName: rulesetName) }
}

extension Datadog.Path.V2.StaticAnalysis.Custom.Ruleset.Rules {
    public func update(authenticationToken: String? = nil, data: Datadog.CustomRuleRequestData? = nil) async throws(Datadog.Failure) -> Datadog.CustomRuleResponse {
        try await self.contract.v2.staticAnalysis.custom.rulesets.rules.update(
            rulesetName: self.rulesetName,
            DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Request.Update(authenticationToken: authenticationToken, data: data)
        )
    }
}
