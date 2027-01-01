public import Datadog_Calls_1
public import Datadog_Calls_2

extension Datadog.Path.V2.Rum.Replay {
    public struct Session: Sendable {
        package let contract: DatadogContracts.API
        package let sessionId: String
    }
}

extension Datadog.Path.V2.Rum.Replay {
    public func session(_ sessionId: String) -> Datadog.Path.V2.Rum.Replay.Session { .init(contract: contract, sessionId: sessionId) }
}

extension Datadog.Path.V2.Rum.Replay.Session {
    public struct Views: Sendable {
        package let contract: DatadogContracts.API
        package let sessionId: String
    }
}

extension Datadog.Path.V2.Rum.Replay.Session {
    public var views: Datadog.Path.V2.Rum.Replay.Session.Views { .init(contract: contract, sessionId: sessionId) }
}
