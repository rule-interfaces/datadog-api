public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.SecurityMonitoring.Batch {
    public struct Resources: Sendable {
        package let contract: DatadogContracts.API
        package let batchId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Batch {
    public var resources: Datadog.Path.V2.SecurityMonitoring.Batch.Resources { .init(contract: contract, batchId: batchId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Batch.Resources {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil, filterQuery: String? = nil) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringBatchMigrationResourcesListResponse {
        try await self.contract.v2.securityMonitoring.batchMigrations.resources.list(
            batchId: self.batchId,
            DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Resources.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, filterQuery: filterQuery)
        )
    }

    public func create(data: Datadog.SecurityMonitoringBatchMigrationResourcesCreateData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringBatchMigrationResourcesCreateResponse {
        try await self.contract.v2.securityMonitoring.batchMigrations.resources.create(
            batchId: self.batchId,
            DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Resources.Request.Create(data: data)
        )
    }

    public func delete(data: Datadog.SecurityMonitoringBatchMigrationResourcesDeleteData) async throws(Datadog.Failure) {
        try await self.contract.v2.securityMonitoring.batchMigrations.resources.delete(
            batchId: self.batchId,
            DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Resources.Request.Delete(data: data)
        )
    }
}
