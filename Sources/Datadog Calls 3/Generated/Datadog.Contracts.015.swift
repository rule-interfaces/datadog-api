public import Datadog_Calls_1
public import Datadog_Calls_2

extension Datadog.Path.V2.Rum.Operations {
    public struct ByName: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Operations {
    public var byName: Datadog.Path.V2.Rum.Operations.ByName { .init(contract: contract) }
}
