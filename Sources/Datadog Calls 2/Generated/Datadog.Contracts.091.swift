public import Datadog_Calls_1

extension Datadog.Path.V2.Incidents {
    public struct Config: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents {
    public var config: Datadog.Path.V2.Incidents.Config { .init(contract: contract) }
}
