public import Datadog_Calls_1
public import Datadog_Calls_3

extension Datadog.Path.V2.Rum.Replay {
    public struct Sessions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Replay {
    public var sessions: Datadog.Path.V2.Rum.Replay.Sessions { .init(contract: contract) }
}
