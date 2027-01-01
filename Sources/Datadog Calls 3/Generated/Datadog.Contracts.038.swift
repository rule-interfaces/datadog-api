public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_15
public import Datadog_Types_20

extension Datadog.Path.V2.Rum.Replay.Session {
    public struct Watches: Sendable {
        package let contract: DatadogContracts.API
        package let sessionId: String
    }
}

extension Datadog.Path.V2.Rum.Replay.Session {
    public var watches: Datadog.Path.V2.Rum.Replay.Session.Watches { .init(contract: contract, sessionId: sessionId) }
}

extension Datadog.Path.V2.Rum.Replay.Session.Watches {
    public func create(data: Datadog.WatchData) async throws(Datadog.Failure) -> Datadog.Watch {
        try await self.contract.v2.rum.replay.sessions.watches.create(sessionId: self.sessionId, DatadogContracts10.V2.Rum.Replay.Sessions.Watches.Request.Create(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.rum.replay.sessions.watches.delete(sessionId: self.sessionId) }
}
