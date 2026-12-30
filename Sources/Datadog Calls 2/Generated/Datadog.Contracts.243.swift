public import Datadog_Calls_1

extension Datadog.Path.V2.Integration {
    public struct Statuspage: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration {
    public var statuspage: Datadog.Path.V2.Integration.Statuspage { .init(contract: contract) }
}
