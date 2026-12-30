public import Datadog_Calls_1
public import Datadog_Calls_3

extension Datadog.Path.V2.Rum.Replay {
    public struct ViewershipHistory: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Replay {
    public var viewershipHistory: Datadog.Path.V2.Rum.Replay.ViewershipHistory { .init(contract: contract) }
}
