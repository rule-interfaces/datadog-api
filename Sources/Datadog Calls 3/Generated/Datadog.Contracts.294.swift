public import Datadog_Calls_1

extension Datadog.Path.V2.StaticAnalysis {
    public struct Ai: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysis {
    public var ai: Datadog.Path.V2.StaticAnalysis.Ai { .init(contract: contract) }
}
