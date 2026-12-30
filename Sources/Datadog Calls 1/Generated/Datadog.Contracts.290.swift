public import Coder
public import Datadog_Contracts_7
public import Datadog_Types_23
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Datadog.Path.V2.DeploymentGates.Evaluations {
    public struct Rules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.DeploymentGates.Evaluations {
    public var rules: Datadog.Path.V2.DeploymentGates.Evaluations.Rules { .init(contract: contract) }
}

extension Datadog.Path.V2.DeploymentGates.Evaluations.Rules {
    public func list(
        filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterGateEvaluationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        filterEvaluationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        filterGateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        filterRuleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        filterService: [String]? = nil,
        filterEnv: [String]? = nil,
        filterIdentifier: [String]? = nil,
        filterVersion: [String]? = nil,
        filterStatus: [DatadogContracts7.V2.DeploymentGates.Evaluations.Rules.Request.ListQuery.FilterStatus]? = nil,
        filterType: [DatadogContracts7.V2.DeploymentGates.Evaluations.Rules.Request.ListQuery.FilterType]? = nil,
        filterDryRun: Bool? = nil,
        filterGateDryRun: Bool? = nil,
        filterName: [String]? = nil,
        pageSize: Int64? = nil,
        pageCursor: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.DeploymentGateRuleEvaluationsResponse {
        try await self.contract.v2.deploymentGates.evaluations.rules.list(
            DatadogContracts7.V2.DeploymentGates.Evaluations.Rules.Request.ListQuery(
                filterFrom: filterFrom,
                filterTo: filterTo,
                filterGateEvaluationId: filterGateEvaluationId,
                filterEvaluationId: filterEvaluationId,
                filterGateId: filterGateId,
                filterRuleId: filterRuleId,
                filterService: filterService,
                filterEnv: filterEnv,
                filterIdentifier: filterIdentifier,
                filterVersion: filterVersion,
                filterStatus: filterStatus,
                filterType: filterType,
                filterDryRun: filterDryRun,
                filterGateDryRun: filterGateDryRun,
                filterName: filterName,
                pageSize: pageSize,
                pageCursor: pageCursor
            )
        )
    }
}
