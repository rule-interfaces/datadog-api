public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring {
    public struct Terraform: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public var terraform: Datadog.Path.V2.SecurityMonitoring.Terraform { .init(contract: contract) }
}
