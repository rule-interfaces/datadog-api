public import Datadog_Calls_1
import Datadog_Contracts_18
public import Datadog_Types_17

extension Datadog.Path.V2.Scorecard {
    public struct Scorecards: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Scorecard {
    public var scorecards: Datadog.Path.V2.Scorecard.Scorecards { .init(contract: contract) }
}

extension Datadog.Path.V2.Scorecard.Scorecards {
    public func list(
        pageOffset: Int64? = nil,
        pageSize: Int64? = nil,
        filterScorecardId: String? = nil,
        filterScorecardName: String? = nil,
        filterScorecardDescription: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListScorecardsResponse {
        try await self.contract.v2.scorecard.scorecards.list(
            DatadogContracts18.V2.Scorecard.Scorecards.Request.ListQuery(
                pageOffset: pageOffset,
                pageSize: pageSize,
                filterScorecardId: filterScorecardId,
                filterScorecardName: filterScorecardName,
                filterScorecardDescription: filterScorecardDescription
            )
        )
    }
}
