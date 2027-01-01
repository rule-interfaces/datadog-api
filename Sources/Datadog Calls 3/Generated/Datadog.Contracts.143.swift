public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring {
    public struct Configuration: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public var configuration: Datadog.Path.V2.SecurityMonitoring.Configuration { .init(contract: contract) }
}
