public import Datadog_Calls_1

extension Datadog.Path.V2.StaticAnalysis {
    public struct Codegen: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysis {
    public var codegen: Datadog.Path.V2.StaticAnalysis.Codegen { .init(contract: contract) }
}
