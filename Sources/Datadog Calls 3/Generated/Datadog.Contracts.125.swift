public import Datadog_Calls_1

extension Datadog.Path.V2.Security {
    public struct ThreatIntel: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security {
    public var threatIntel: Datadog.Path.V2.Security.ThreatIntel { .init(contract: contract) }
}
