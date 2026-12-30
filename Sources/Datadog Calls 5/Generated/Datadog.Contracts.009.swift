public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_12
public import Datadog_Types_24

extension Datadog.Path.V2.SiemHistoricalDetections {
    public struct Jobs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SiemHistoricalDetections {
    public var jobs: Datadog.Path.V2.SiemHistoricalDetections.Jobs { .init(contract: contract) }
}

extension Datadog.Path.V2.SiemHistoricalDetections.Jobs {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil, sort: String? = nil, filterQuery: String? = nil) async throws(Datadog.Failure) -> Datadog.ListHistoricalJobsResponse {
        try await self.contract.v2.siemHistoricalDetections.jobs.list(
            DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, sort: sort, filterQuery: filterQuery)
        )
    }

    public func create(data: Datadog.RunHistoricalJobRequestData? = nil) async throws(Datadog.Failure) -> Datadog.JobCreateResponse {
        try await self.contract.v2.siemHistoricalDetections.jobs.create(DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Request.Create(data: data))
    }
}
