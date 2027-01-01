import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_17
public import Datadog_Types_19

extension Datadog.Path.V2.CloudSecurityManagement {
    public struct ResourceFilters: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.CloudSecurityManagement {
    public var resourceFilters: Datadog.Path.V2.CloudSecurityManagement.ResourceFilters { .init(contract: contract) }
}

extension Datadog.Path.V2.CloudSecurityManagement.ResourceFilters {
    public func get(cloudProvider: String? = nil, accountId: String? = nil, skipCache: Bool? = nil) async throws(Datadog.Failure) -> Datadog.GetResourceEvaluationFiltersResponse {
        try await self.contract.v2.cloudSecurityManagement.resourceFilters.get(
            DatadogContracts2.V2.CloudSecurityManagement.ResourceFilters.Request.GetQuery(cloudProvider: cloudProvider, accountId: accountId, skipCache: skipCache)
        )
    }

    public func replace(data: Datadog.UpdateResourceEvaluationFiltersRequestData) async throws(Datadog.Failure) -> Datadog.UpdateResourceEvaluationFiltersResponse {
        try await self.contract.v2.cloudSecurityManagement.resourceFilters.replace(DatadogContracts2.V2.CloudSecurityManagement.ResourceFilters.Request.Replace(data: data))
    }
}
