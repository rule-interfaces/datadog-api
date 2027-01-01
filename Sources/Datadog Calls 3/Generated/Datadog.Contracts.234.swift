public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring.Rule {
    public struct Restore: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rule {
    public var restore: Datadog.Path.V2.SecurityMonitoring.Rule.Restore { .init(contract: contract, ruleId: ruleId) }
}
