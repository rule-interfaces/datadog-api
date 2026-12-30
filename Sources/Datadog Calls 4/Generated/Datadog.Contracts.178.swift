public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_22
public import Datadog_Types_23

extension Datadog.Path.V2.SecurityMonitoring {
    public struct Datasets: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public var datasets: Datadog.Path.V2.SecurityMonitoring.Datasets { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Datasets {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        sort: String? = nil,
        filterQuery: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringDatasetsListResponse {
        try await self.contract.v2.securityMonitoring.datasets.list(
            DatadogContracts2.V2.SecurityMonitoring.Datasets.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, sort: sort, filterQuery: filterQuery)
        )
    }

    public func create(data: Datadog.SecurityMonitoringDatasetCreateData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringDatasetCreateResponse {
        try await self.contract.v2.securityMonitoring.datasets.create(DatadogContracts2.V2.SecurityMonitoring.Datasets.Request.Create(data: data))
    }
}
