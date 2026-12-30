public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Integration: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var integration: Datadog.Path.V2.Integration { .init(contract: contract) }
}
