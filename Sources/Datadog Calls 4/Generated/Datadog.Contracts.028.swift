public import Datadog_Calls_1
public import Datadog_Calls_3

extension Datadog.Path.V2.Rum {
    public struct Recover: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum {
    public var recover: Datadog.Path.V2.Rum.Recover { .init(contract: contract) }
}
