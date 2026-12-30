public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring.Rules.Hygiene {
    public struct Actions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules.Hygiene {
    public var actions: Datadog.Path.V2.SecurityMonitoring.Rules.Hygiene.Actions { .init(contract: contract) }
}
