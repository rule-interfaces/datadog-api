public import Datadog_Calls_1

extension Datadog.Path.V1 {
    public struct SecurityAnalytics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var securityAnalytics: Datadog.Path.V1.SecurityAnalytics { .init(contract: contract) }
}
