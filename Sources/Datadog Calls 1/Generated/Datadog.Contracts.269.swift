public import Coder
public import Datadog_Contracts_3
public import Datadog_Types_16
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Datadog.Path.V2.DeploymentGates {
    public struct Evaluations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.DeploymentGates {
    public var evaluations: Datadog.Path.V2.DeploymentGates.Evaluations { .init(contract: contract) }
}

extension Datadog.Path.V2.DeploymentGates.Evaluations {
    public func list(
        filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterService: [String]? = nil,
        filterEnv: [String]? = nil,
        filterIdentifier: [String]? = nil,
        filterStatus: [DatadogContracts3.V2.DeploymentGates.Evaluations.Request.ListQuery.FilterStatus]? = nil,
        filterDryRun: Bool? = nil,
        filterEvaluationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        filterGateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        filterVersion: [String]? = nil,
        pageSize: Int64? = nil,
        pageCursor: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.DeploymentGateEvaluationsResponse {
        try await self.contract.v2.deploymentGates.evaluations.list(
            DatadogContracts3.V2.DeploymentGates.Evaluations.Request.ListQuery(
                filterFrom: filterFrom,
                filterTo: filterTo,
                filterService: filterService,
                filterEnv: filterEnv,
                filterIdentifier: filterIdentifier,
                filterStatus: filterStatus,
                filterDryRun: filterDryRun,
                filterEvaluationId: filterEvaluationId,
                filterGateId: filterGateId,
                filterVersion: filterVersion,
                pageSize: pageSize,
                pageCursor: pageCursor
            )
        )
    }
}
