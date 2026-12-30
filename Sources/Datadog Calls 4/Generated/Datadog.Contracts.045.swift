public import Datadog_Calls_1
public import Datadog_Calls_3

extension Datadog.Path.V2.Rum.Replay.Session {
    public struct View: Sendable {
        package let contract: DatadogContracts.API
        package let sessionId: String
        package let viewId: String
    }
}

extension Datadog.Path.V2.Rum.Replay.Session {
    public func view(_ viewId: String) -> Datadog.Path.V2.Rum.Replay.Session.View { .init(contract: contract, sessionId: sessionId, viewId: viewId) }
}
