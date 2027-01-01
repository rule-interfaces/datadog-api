public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_20

extension Datadog.Path.V2.Rum.Replay.Session {
    public struct Watchers: Sendable {
        package let contract: DatadogContracts.API
        package let sessionId: String
    }
}

extension Datadog.Path.V2.Rum.Replay.Session {
    public var watchers: Datadog.Path.V2.Rum.Replay.Session.Watchers { .init(contract: contract, sessionId: sessionId) }
}

extension Datadog.Path.V2.Rum.Replay.Session.Watchers {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil) async throws(Datadog.Failure) -> Datadog.WatcherArray {
        try await self.contract.v2.rum.replay.sessions.watchers.list(
            sessionId: self.sessionId,
            DatadogContracts10.V2.Rum.Replay.Sessions.Watchers.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber)
        )
    }
}
