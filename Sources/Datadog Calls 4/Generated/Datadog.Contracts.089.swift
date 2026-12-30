public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_17

extension Datadog.Path.V2.Security {
    public struct Findings: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security {
    public var findings: Datadog.Path.V2.Security.Findings { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings {
    public func list(filterQuery: String? = nil, pageCursor: String? = nil, pageLimit: Int64? = nil, sort: String? = nil) async throws(Datadog.Failure) -> Datadog.ListSecurityFindingsResponse {
        try await self.contract.v2.security.findings.list(DatadogContracts1.V2.Security.Findings.Request.ListQuery(filterQuery: filterQuery, pageCursor: pageCursor, pageLimit: pageLimit, sort: sort))
    }
}
