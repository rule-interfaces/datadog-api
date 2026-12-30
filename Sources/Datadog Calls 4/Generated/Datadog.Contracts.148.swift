public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityMonitoring {
    public struct BatchMigrations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public var batchMigrations: Datadog.Path.V2.SecurityMonitoring.BatchMigrations { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.BatchMigrations {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil, filterQuery: String? = nil) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringBatchMigrationsListResponse {
        try await self.contract.v2.securityMonitoring.batchMigrations.list(
            DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, filterQuery: filterQuery)
        )
    }

    public func create(data: Datadog.SecurityMonitoringBatchMigrationCreateData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringBatchMigrationResponse {
        try await self.contract.v2.securityMonitoring.batchMigrations.create(DatadogContracts2.V2.SecurityMonitoring.BatchMigrations.Request.Create(data: data))
    }
}
