public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Audit: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var audit: Datadog.Path.V2.Audit { .init(contract: contract) }
}
