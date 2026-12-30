public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public struct Suppressions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public var suppressions: Datadog.Path.V2.SecurityMonitoring.Configuration.Suppressions { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.Suppressions {
    public func list(
        query: String? = nil,
        sort: String? = nil,
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringPaginatedSuppressionsResponse {
        try await self.contract.v2.securityMonitoring.configuration.suppressions.list(
            DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Request.ListQuery(query: query, sort: sort, pageSize: pageSize, pageNumber: pageNumber)
        )
    }

    public func create(data: Datadog.SecurityMonitoringSuppressionCreateData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSuppressionResponse {
        try await self.contract.v2.securityMonitoring.configuration.suppressions.create(DatadogContracts2.V2.SecurityMonitoring.Configuration.Suppressions.Request.Create(data: data))
    }
}
