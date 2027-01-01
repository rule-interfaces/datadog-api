public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring.Dataset {
    public struct Version: Sendable {
        package let contract: DatadogContracts.API
        package let datasetId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Dataset {
    public var version: Datadog.Path.V2.SecurityMonitoring.Dataset.Version { .init(contract: contract, datasetId: datasetId) }
}
