public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring {
    public struct CloudWorkloadSecurity: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public var cloudWorkloadSecurity: Datadog.Path.V2.SecurityMonitoring.CloudWorkloadSecurity { .init(contract: contract) }
}
