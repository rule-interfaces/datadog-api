public import Datadog_Calls_1

extension Datadog.Path.V2.IntegrationInterfaces {
    public struct ElasticCloud: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.IntegrationInterfaces {
    public var elasticCloud: Datadog.Path.V2.IntegrationInterfaces.ElasticCloud { .init(contract: contract) }
}
