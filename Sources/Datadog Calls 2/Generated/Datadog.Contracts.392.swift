public import Datadog_Calls_1

extension Datadog.Path.V2.ReferenceTables {
    public struct Queries: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ReferenceTables {
    public var queries: Datadog.Path.V2.ReferenceTables.Queries { .init(contract: contract) }
}
