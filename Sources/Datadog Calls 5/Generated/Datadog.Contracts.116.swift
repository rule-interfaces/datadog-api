public import Datadog_Calls_1

extension Datadog.Path.V2.Synthetics {
    public struct Variable: Sendable {
        package let contract: DatadogContracts.API
        package let variableId: String
    }
}

extension Datadog.Path.V2.Synthetics {
    public func variable(_ variableId: String) -> Datadog.Path.V2.Synthetics.Variable { .init(contract: contract, variableId: variableId) }
}
