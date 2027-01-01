public import Datadog_Calls_1

extension Datadog.Path.V2.Reporting {
    public struct Dataset: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Reporting {
    public var dataset: Datadog.Path.V2.Reporting.Dataset { .init(contract: contract) }
}
