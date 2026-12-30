public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Replay: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var replay: Datadog.Path.V2.Replay { .init(contract: contract) }
}
