public import Datadog_Calls_1

extension Datadog.Path.V1 {
    public struct Integration: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var integration: Datadog.Path.V1.Integration { .init(contract: contract) }
}
