public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_17
public import Datadog_Types_19

extension Datadog.Path.V2.Security.Findings {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Findings {
    public var search: Datadog.Path.V2.Security.Findings.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Findings.Search {
    public func callAsFunction(data: Datadog.SecurityFindingsSearchRequestData? = nil) async throws(Datadog.Failure) -> Datadog.ListSecurityFindingsResponse {
        try await self.contract.v2.security.findings.search(DatadogContracts10.V2.Security.Findings.Search.RequestValues.CallAsFunction(data: data))
    }
}
