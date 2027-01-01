public import Datadog_Calls_1

extension Datadog.Path.V2.Usage {
    public struct Admin: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Usage {
    public var admin: Datadog.Path.V2.Usage.Admin { .init(contract: contract) }
}
