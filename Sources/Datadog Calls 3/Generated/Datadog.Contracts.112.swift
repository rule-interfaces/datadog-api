public import Datadog_Calls_1

extension Datadog.Path.V2.Security {
    public struct Ownership: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security {
    public var ownership: Datadog.Path.V2.Security.Ownership { .init(contract: contract) }
}
