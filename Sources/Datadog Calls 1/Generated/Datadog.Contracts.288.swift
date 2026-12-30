import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_20

extension Datadog.Path.V2 {
    public struct DeploymentGates: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var deploymentGates: Datadog.Path.V2.DeploymentGates { .init(contract: contract) }
}

extension Datadog.Path.V2.DeploymentGates {
    public func list(
        filterService: String? = nil,
        filterEnv: String? = nil,
        filterIdentifier: String? = nil,
        filterDryRun: Bool? = nil,
        pageCursor: String? = nil,
        pageSize: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.DeploymentGatesListResponse {
        try await self.contract.v2.deploymentGates.list(
            DatadogContracts7.V2.DeploymentGates.Request.ListQuery(
                filterService: filterService,
                filterEnv: filterEnv,
                filterIdentifier: filterIdentifier,
                filterDryRun: filterDryRun,
                pageCursor: pageCursor,
                pageSize: pageSize
            )
        )
    }

    public func create(data: Datadog.CreateDeploymentGateParamsData) async throws(Datadog.Failure) -> Datadog.DeploymentGateResponse {
        try await self.contract.v2.deploymentGates.create(DatadogContracts7.V2.DeploymentGates.Request.Create(data: data))
    }
}
