import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_23

extension Datadog.Path.V2.ComplianceFindings {
    public struct RuleBasedView: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ComplianceFindings {
    public var ruleBasedView: Datadog.Path.V2.ComplianceFindings.RuleBasedView { .init(contract: contract) }
}

extension Datadog.Path.V2.ComplianceFindings.RuleBasedView {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        to: Int64,
        framework: String? = nil,
        version: String? = nil,
        queryFindingsWithoutFrameworkVersion: Bool? = nil,
        includeRulesWithoutFindings: Bool? = nil,
        isCustom: Bool? = nil,
        query: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.RuleBasedViewResponse {
        try await self.contract.v2.complianceFindings.ruleBasedView.get(
            DatadogContracts6.V2.ComplianceFindings.RuleBasedView.Request.GetQuery(
                to: to,
                framework: framework,
                version: version,
                queryFindingsWithoutFrameworkVersion: queryFindingsWithoutFrameworkVersion,
                includeRulesWithoutFindings: includeRulesWithoutFindings,
                isCustom: isCustom,
                query: query
            )
        )
    }
}
