public import Datadog_Calls_1

extension Datadog.Path.V2.IntegrationInterfaces {
    public struct TemporalCloudOpenmetrics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces {
    public var temporalCloudOpenmetrics: Datadog.Path.V2.IntegrationInterfaces.TemporalCloudOpenmetrics { .init(contract: contract) }
}
