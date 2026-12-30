public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct StaticAnalysis: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var staticAnalysis: Datadog.Path.V2.StaticAnalysis { .init(contract: contract) }
}
