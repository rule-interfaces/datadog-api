public import Datadog_Calls_1
public import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.Security.CodeSecurity {
    public struct IacCustomRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.CodeSecurity {
    public var iacCustomRules: Datadog.Path.V2.Security.CodeSecurity.IacCustomRules { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.CodeSecurity.IacCustomRules {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        filterPlatform: DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Request.ListQuery.FilterPlatform? = nil,
        filterProvider: String? = nil,
        filterIsPublished: Bool? = nil,
        filterQuery: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.SecurityIaCCustomRulesResponse {
        try await self.contract.v2.security.codeSecurity.iacCustomRules.list(
            DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Request.ListQuery(
                pageSize: pageSize,
                pageNumber: pageNumber,
                filterPlatform: filterPlatform,
                filterProvider: filterProvider,
                filterIsPublished: filterIsPublished,
                filterQuery: filterQuery
            )
        )
    }

    public func create(data: Datadog.SecurityIaCCustomRuleCreateData) async throws(Datadog.Failure) -> Datadog.SecurityIaCCustomRuleResponse {
        try await self.contract.v2.security.codeSecurity.iacCustomRules.create(DatadogContracts1.V2.Security.CodeSecurity.IacCustomRules.Request.Create(data: data))
    }
}
