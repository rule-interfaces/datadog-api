public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct RestrictionPolicy: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var restrictionPolicy: Datadog.Path.V2.RestrictionPolicy { .init(contract: contract) }
}
