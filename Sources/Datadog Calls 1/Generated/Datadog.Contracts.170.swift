public import Datadog_Types

extension Datadog.Path.V2.Cost.Budget {
    public struct Csv: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.Budget {
    public var csv: Datadog.Path.V2.Cost.Budget.Csv { .init(contract: contract) }
}
