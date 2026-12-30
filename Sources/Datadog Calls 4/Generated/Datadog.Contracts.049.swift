public import Datadog_Calls_1
public import Datadog_Calls_3

extension Datadog.Path.V2.Rum.Application {
    public struct Relationships: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Rum.Application {
    public var relationships: Datadog.Path.V2.Rum.Application.Relationships { .init(contract: contract, id: id) }
}
