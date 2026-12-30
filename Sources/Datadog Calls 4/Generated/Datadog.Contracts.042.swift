public import Datadog_Calls_1
public import Datadog_Calls_3

extension Datadog.Path.V2.Rum.Replay.Session {
    public struct Views: Sendable {
        package let contract: DatadogContracts.API
        package let sessionId: String
    }
}

extension Datadog.Path.V2.Rum.Replay.Session {
    public var views: Datadog.Path.V2.Rum.Replay.Session.Views { .init(contract: contract, sessionId: sessionId) }
}
