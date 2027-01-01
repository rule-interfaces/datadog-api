public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct SecurityMonitoring: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var securityMonitoring: Datadog.Path.V2.SecurityMonitoring { .init(contract: contract) }
}
