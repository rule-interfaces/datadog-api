public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Security: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var security: Datadog.Path.V2.Security { .init(contract: contract) }
}
