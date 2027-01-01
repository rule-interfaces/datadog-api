public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring.Rule {
    public struct Hygiene: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rule {
    public var hygiene: Datadog.Path.V2.SecurityMonitoring.Rule.Hygiene { .init(contract: contract, ruleId: ruleId) }
}
