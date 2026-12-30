public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Services: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var services: Datadog.Path.V2.Services { .init(contract: contract) }
}
