public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public struct Hygiene: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rules {
    public var hygiene: Datadog.Path.V2.SecurityMonitoring.Rules.Hygiene { .init(contract: contract) }
}
