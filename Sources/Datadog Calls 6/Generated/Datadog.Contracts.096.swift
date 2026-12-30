public import Datadog_Calls_1

extension Datadog.Path {
    public struct V1: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path {
    public var v1: Datadog.Path.V1 { .init(contract: contract) }
}
