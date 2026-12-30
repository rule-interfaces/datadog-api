public import Datadog_Calls_1

extension Datadog.Path.V2.Incidents.Config {
    public struct Global: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public var global: Datadog.Path.V2.Incidents.Config.Global { .init(contract: contract) }
}
