public import Datadog_Types

extension Datadog.Path {
    public struct V2: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path {
    public var v2: Datadog.Path.V2 { .init(contract: contract) }
}
