public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct SensitiveDataScanner: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var sensitiveDataScanner: Datadog.Path.V2.SensitiveDataScanner { .init(contract: contract) }
}
