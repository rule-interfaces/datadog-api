public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.StaticAnalysis.Custom {
    public struct Rulesets: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysis.Custom {
    public var rulesets: Datadog.Path.V2.StaticAnalysis.Custom.Rulesets { .init(contract: contract) }
}

extension Datadog.Path.V2.StaticAnalysis.Custom.Rulesets {
    public func list() async throws(Datadog.Failure) -> Datadog.CustomRulesetListResponse { try await self.contract.v2.staticAnalysis.custom.rulesets.list() }

    public func replace(data: Datadog.CustomRulesetRequestData? = nil) async throws(Datadog.Failure) -> Datadog.CustomRulesetResponse {
        try await self.contract.v2.staticAnalysis.custom.rulesets.replace(DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Request.Replace(data: data))
    }
}
