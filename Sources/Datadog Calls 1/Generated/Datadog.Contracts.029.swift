import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_22

extension Datadog.Path.V2.Agenthealth {
    public struct Issues: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Agenthealth {
    public var issues: Datadog.Path.V2.Agenthealth.Issues { .init(contract: contract) }
}

extension Datadog.Path.V2.Agenthealth.Issues {
    public func list(
        countBy: String? = nil,
        pageLimit: Int64? = nil,
        pageOffset: Int64? = nil,
        filterSeverity: String? = nil,
        filterCategory: String? = nil,
        filterIssueType: String? = nil,
        filterResourceKind: String? = nil,
        filterResourceId: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.AgentHealthIssuesResponse {
        try await self.contract.v2.agenthealth.issues.list(
            DatadogContracts3.V2.Agenthealth.Issues.Request.ListQuery(
                countBy: countBy,
                pageLimit: pageLimit,
                pageOffset: pageOffset,
                filterSeverity: filterSeverity,
                filterCategory: filterCategory,
                filterIssueType: filterIssueType,
                filterResourceKind: filterResourceKind,
                filterResourceId: filterResourceId
            )
        )
    }
}
