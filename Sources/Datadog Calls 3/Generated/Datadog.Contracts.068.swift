public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityEntities {
    public struct RiskScores: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityEntities {
    public var riskScores: Datadog.Path.V2.SecurityEntities.RiskScores { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityEntities.RiskScores {
    public func list(
        from: Int64? = nil,
        to: Int64? = nil,
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        pageQueryId: String? = nil,
        filterSort: String? = nil,
        filterQuery: String? = nil,
        entityType: [String]? = nil
    ) async throws(Datadog.Failure) -> Datadog.SecurityEntityRiskScoresResponse {
        try await self.contract.v2.securityEntities.riskScores.list(
            DatadogContracts10.V2.SecurityEntities.RiskScores.Request.ListQuery(
                from: from,
                to: to,
                pageSize: pageSize,
                pageNumber: pageNumber,
                pageQueryId: pageQueryId,
                filterSort: filterSort,
                filterQuery: filterQuery,
                entityType: entityType
            )
        )
    }
}
