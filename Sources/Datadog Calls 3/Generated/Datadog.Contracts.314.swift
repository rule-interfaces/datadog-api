public import Datadog_Calls_1

extension Datadog.Path.V2.StaticAnalysis {
    public struct DefaultRulesets: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysis {
    public var defaultRulesets: Datadog.Path.V2.StaticAnalysis.DefaultRulesets { .init(contract: contract) }
}
