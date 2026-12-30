public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Apicatalog: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var apicatalog: Datadog.Path.V2.Apicatalog { .init(contract: contract) }
}
