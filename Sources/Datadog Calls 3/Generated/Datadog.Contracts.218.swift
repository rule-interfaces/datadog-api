public import Datadog_Calls_1
public import Datadog_Contracts_16
public import Datadog_Types_21

extension Datadog.Path.V2.PostureManagement {
    public struct Findings: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.PostureManagement {
    public var findings: Datadog.Path.V2.PostureManagement.Findings { .init(contract: contract) }
}

extension Datadog.Path.V2.PostureManagement.Findings {
    public func list(
        pageLimit: Int64? = nil,
        snapshotTimestamp: Int64? = nil,
        pageCursor: String? = nil,
        filterTags: String? = nil,
        filterEvaluationChangedAt: String? = nil,
        filterMuted: Bool? = nil,
        filterRuleId: String? = nil,
        filterRuleName: String? = nil,
        filterResourceType: String? = nil,
        filterResourceId: String? = nil,
        filterDiscoveryTimestamp: String? = nil,
        filterEvaluation: DatadogContracts16.V2.PostureManagement.Findings.Request.ListQuery.FilterEvaluation? = nil,
        filterStatus: DatadogContracts16.V2.PostureManagement.Findings.Request.ListQuery.FilterStatus? = nil,
        filterVulnerabilityType: [DatadogContracts16.V2.PostureManagement.Findings.Request.ListQuery.FilterVulnerabilityType]? = nil,
        detailedFindings: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListFindingsResponse {
        try await self.contract.v2.postureManagement.findings.list(
            DatadogContracts16.V2.PostureManagement.Findings.Request.ListQuery(
                pageLimit: pageLimit,
                snapshotTimestamp: snapshotTimestamp,
                pageCursor: pageCursor,
                filterTags: filterTags,
                filterEvaluationChangedAt: filterEvaluationChangedAt,
                filterMuted: filterMuted,
                filterRuleId: filterRuleId,
                filterRuleName: filterRuleName,
                filterResourceType: filterResourceType,
                filterResourceId: filterResourceId,
                filterDiscoveryTimestamp: filterDiscoveryTimestamp,
                filterEvaluation: filterEvaluation,
                filterStatus: filterStatus,
                filterVulnerabilityType: filterVulnerabilityType,
                detailedFindings: detailedFindings
            )
        )
    }
}
