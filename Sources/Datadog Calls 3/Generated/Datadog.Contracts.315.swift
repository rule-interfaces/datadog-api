public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_11
public import Datadog_Types_24

extension Datadog.Path.V2.StaticAnalysis {
    public struct Rulesets: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysis {
    public var rulesets: Datadog.Path.V2.StaticAnalysis.Rulesets { .init(contract: contract) }
}

extension Datadog.Path.V2.StaticAnalysis.Rulesets {
    public func create(authenticationToken: String? = nil, data: Datadog.GetMultipleRulesetsRequestData? = nil) async throws(Datadog.Failure) -> Datadog.GetMultipleRulesetsResponse {
        try await self.contract.v2.staticAnalysis.rulesets.create(DatadogContracts12.V2.StaticAnalysis.Rulesets.Request.Create(authenticationToken: authenticationToken, data: data))
    }
}
