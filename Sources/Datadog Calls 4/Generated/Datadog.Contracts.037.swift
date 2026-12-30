public import Coder
public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18
public import Datadog_Types_19
public import IETF_RFC_9562

extension Datadog.Path.V2.Rum.Replay.ViewershipHistory {
    public struct Sessions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Replay.ViewershipHistory {
    public var sessions: Datadog.Path.V2.Rum.Replay.ViewershipHistory.Sessions { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Replay.ViewershipHistory.Sessions {
    public func list(
        filterWatchedAtStart: Int64? = nil,
        pageNumber: Int64? = nil,
        filterCreatedBy: String? = nil,
        filterWatchedAtEnd: Int64? = nil,
        filterSessionIds: String? = nil,
        pageSize: Int64? = nil,
        filterApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Datadog.Failure) -> Datadog.ViewershipHistorySessionArray {
        try await self.contract.v2.rum.replay.viewershipHistory.sessions.list(
            DatadogContracts18.V2.Rum.Replay.ViewershipHistory.Sessions.Request.ListQuery(
                filterWatchedAtStart: filterWatchedAtStart,
                pageNumber: pageNumber,
                filterCreatedBy: filterCreatedBy,
                filterWatchedAtEnd: filterWatchedAtEnd,
                filterSessionIds: filterSessionIds,
                pageSize: pageSize,
                filterApplicationId: filterApplicationId
            )
        )
    }
}
