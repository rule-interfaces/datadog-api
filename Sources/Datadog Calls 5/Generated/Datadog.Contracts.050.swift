public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_23

extension Datadog.Path.V2.StaticAnalysis.Codegen {
    public struct Rulesets: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysis.Codegen {
    public var rulesets: Datadog.Path.V2.StaticAnalysis.Codegen.Rulesets { .init(contract: contract) }
}

extension Datadog.Path.V2.StaticAnalysis.Codegen.Rulesets {
    public func list() async throws(Datadog.Failure) -> Datadog.SastRulesetsResponse { try await self.contract.v2.staticAnalysis.codegen.rulesets.list() }
}
