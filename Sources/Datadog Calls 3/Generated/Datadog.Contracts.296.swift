public import Datadog_Calls_1

extension Datadog.Path.V2.Reporting {
    public struct DatasetStep: Sendable {
        package let contract: DatadogContracts.API
        package let datasetId: String
    }
}

extension Datadog.Path.V2.Reporting {
    public func dataset(_ datasetId: String) -> Datadog.Path.V2.Reporting.DatasetStep { .init(contract: contract, datasetId: datasetId) }
}
