public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring.Configuration.CriticalAssets {
    public struct Rules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.CriticalAssets {
    public var rules: Datadog.Path.V2.SecurityMonitoring.Configuration.CriticalAssets.Rules { .init(contract: contract) }
}
