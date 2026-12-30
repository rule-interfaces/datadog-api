public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_23

extension Datadog.Path.V2.Reporting.DatasetStep {
    public struct Schedules: Sendable {
        package let contract: DatadogContracts.API
        package let datasetId: String
    }
}

extension Datadog.Path.V2.Reporting.DatasetStep {
    public var schedules: Datadog.Path.V2.Reporting.DatasetStep.Schedules { .init(contract: contract, datasetId: datasetId) }
}

extension Datadog.Path.V2.Reporting.DatasetStep.Schedules {
    public func list() async throws(Datadog.Failure) -> Datadog.DatasetReportScheduleListResponse { try await self.contract.v2.reporting.dataset.schedules.list(datasetId: self.datasetId) }
}
