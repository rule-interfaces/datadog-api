public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_19

extension Datadog.Path.V2.Security.CodeSecurity.IacCustomRule {
    public struct Revisions: Sendable {
        package let contract: DatadogContracts.API
        package let ruleId: String
    }
}

extension Datadog.Path.V2.Security.CodeSecurity.IacCustomRule {
    public var revisions: Datadog.Path.V2.Security.CodeSecurity.IacCustomRule.Revisions { .init(contract: contract, ruleId: ruleId) }
}

extension Datadog.Path.V2.Security.CodeSecurity.IacCustomRule.Revisions {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil) async throws(Datadog.Failure) -> Datadog.SecurityIaCCustomRuleRevisionsResponse {
        try await self.contract.v2.security.codeSecurity.iacCustomRules.revisions.list(
            ruleId: self.ruleId,
            DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Revisions.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber)
        )
    }
}
