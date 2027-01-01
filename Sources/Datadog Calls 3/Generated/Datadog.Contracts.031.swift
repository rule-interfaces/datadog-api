public import Datadog_Calls_1
public import Datadog_Calls_2

extension Datadog.Path.V2.Rum.Replay {
    public struct Sessions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Replay {
    public var sessions: Datadog.Path.V2.Rum.Replay.Sessions { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Replay {
    public struct ViewershipHistory: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Replay {
    public var viewershipHistory: Datadog.Path.V2.Rum.Replay.ViewershipHistory { .init(contract: contract) }
}
