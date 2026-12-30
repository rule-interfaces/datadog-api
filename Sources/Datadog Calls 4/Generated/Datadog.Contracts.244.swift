public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25

extension Datadog.Path.V2.SecurityMonitoring.Rule {
    public struct VersionHistory: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Rule {
    public var versionHistory: Datadog.Path.V2.SecurityMonitoring.Rule.VersionHistory { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Rule.VersionHistory {
    public func get(pageSize: Int64? = nil, pageNumber: Int64? = nil) async throws(Datadog.Failure) -> Datadog.GetRuleVersionHistoryResponse {
        try await self.contract.v2.securityMonitoring.rules.versionHistory.get(
            ruleId: self.ruleId,
            DatadogContracts2.V2.SecurityMonitoring.Rules.VersionHistory.Request.GetQuery(pageSize: pageSize, pageNumber: pageNumber)
        )
    }
}
