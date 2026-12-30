public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_16

extension Datadog.Path.V2.StaticAnalysis {
    public struct Language: Sendable {
        package let contract: DatadogContracts.API
        package let language: String
    }
}

extension Datadog.Path.V2.StaticAnalysis {
    public func language(_ language: String) -> Datadog.Path.V2.StaticAnalysis.Language { .init(contract: contract, language: language) }
}

extension Datadog.Path.V2.StaticAnalysis.Language {
    public func get() async throws(Datadog.Failure) -> Datadog.DefaultRulesetsPerLanguageResponse { try await self.contract.v2.staticAnalysis.defaultRulesets.get(language: self.language) }
}
