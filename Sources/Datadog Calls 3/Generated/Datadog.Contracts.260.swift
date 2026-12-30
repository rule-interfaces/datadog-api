public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct ReferenceTables: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var referenceTables: Datadog.Path.V2.ReferenceTables { .init(contract: contract) }
}
