public import Datadog_Calls_1
public import Datadog_Calls_2

extension Datadog.Path.V2.Rum {
    public struct Replay: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum {
    public var replay: Datadog.Path.V2.Rum.Replay { .init(contract: contract) }
}
