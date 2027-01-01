public import Datadog_Types

extension Datadog.Path.V2 {
    public struct BitsAi: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var bitsAi: Datadog.Path.V2.BitsAi { .init(contract: contract) }
}
