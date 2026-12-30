public import Datadog_Calls_1

extension Datadog.Path.V2.RateLimits {
    public struct Instances: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.RateLimits {
    public var instances: Datadog.Path.V2.RateLimits.Instances { .init(contract: contract) }
}
