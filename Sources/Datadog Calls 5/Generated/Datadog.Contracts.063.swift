public import Datadog_Calls_1

extension Datadog.Path.V2.StaticAnalysis {
    public struct StaticAnalysisServer: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysis {
    public var staticAnalysisServer: Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer { .init(contract: contract) }
}
