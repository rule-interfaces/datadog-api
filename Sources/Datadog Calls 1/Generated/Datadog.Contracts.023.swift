public import Datadog_Contracts_3
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.Actions {
    public struct ExecutionPolicies: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Actions {
    public var executionPolicies: Datadog.Path.V2.Actions.ExecutionPolicies { .init(contract: contract) }
}

extension Datadog.Path.V2.Actions.ExecutionPolicies {
    public func list(
        pageSize: Int32? = nil,
        pageNumber: Int32? = nil,
        filterName: String? = nil,
        filterIds: [String]? = nil,
        filterIntegration: [DatadogContracts3.V2.Actions.ExecutionPolicies.Request.ListQuery.FilterIntegration]? = nil,
        filterEffects: [DatadogContracts3.V2.Actions.ExecutionPolicies.Request.ListQuery.FilterEffects]? = nil,
        filterCreatorIds: [String]? = nil,
        sort: [String]? = nil
    ) async throws(Datadog.Failure) -> Datadog.ExecutionPolicyListResponse {
        try await self.contract.v2.actions.executionPolicies.list(
            DatadogContracts3.V2.Actions.ExecutionPolicies.Request.ListQuery(
                pageSize: pageSize,
                pageNumber: pageNumber,
                filterName: filterName,
                filterIds: filterIds,
                filterIntegration: filterIntegration,
                filterEffects: filterEffects,
                filterCreatorIds: filterCreatorIds,
                sort: sort
            )
        )
    }

    public func create(data: Datadog.ExecutionPolicyCreateRequestData) async throws(Datadog.Failure) -> Datadog.ExecutionPolicyResponse {
        try await self.contract.v2.actions.executionPolicies.create(DatadogContracts3.V2.Actions.ExecutionPolicies.Request.Create(data: data))
    }
}
