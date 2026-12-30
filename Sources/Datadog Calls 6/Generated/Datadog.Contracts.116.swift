public import Datadog_Calls_1

extension Datadog.Path.V1 {
    public struct Host: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var host: Datadog.Path.V1.Host { .init(contract: contract) }
}
