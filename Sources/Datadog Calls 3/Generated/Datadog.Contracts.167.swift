public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring {
    public struct ContentPacks: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public var contentPacks: Datadog.Path.V2.SecurityMonitoring.ContentPacks { .init(contract: contract) }
}
