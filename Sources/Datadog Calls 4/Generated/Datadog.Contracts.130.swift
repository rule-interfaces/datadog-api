public import Datadog_Calls_1
public import Datadog_Contracts_1
import Datadog_Contracts_25

extension Datadog.Path.V2.Security.Siem.Entity {
    public struct Contributors: Sendable {
        package let contract: DatadogContracts.API
        package let entityId: String
    }
}

extension Datadog.Path.V2.Security.Siem.Entity {
    public var contributors: Datadog.Path.V2.Security.Siem.Entity.Contributors { .init(contract: contract, entityId: entityId) }
}

extension Datadog.Path.V2.Security.Siem.Entity.Contributors {
    public func get(
        limit: Int64? = nil,
        sort: String? = nil,
        filterType: [DatadogContracts1.V2.Security.Siem.EntityRisks.Contributors.Request.GetQuery.FilterType]? = nil,
        filterSeverity: [DatadogContracts1.V2.Security.Siem.EntityRisks.Contributors.Request.GetQuery.FilterSeverity]? = nil,
        filterLogSource: [String]? = nil,
        filterContributingOnly: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.EntityRiskContributorsResponse {
        try await self.contract.v2.security.siem.entityRisks.contributors.get(
            entityId: self.entityId,
            DatadogContracts1.V2.Security.Siem.EntityRisks.Contributors.Request.GetQuery(
                limit: limit,
                sort: sort,
                filterType: filterType,
                filterSeverity: filterSeverity,
                filterLogSource: filterLogSource,
                filterContributingOnly: filterContributingOnly
            )
        )
    }
}
