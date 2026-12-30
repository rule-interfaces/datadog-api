public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct StaticAnalysisSca: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var staticAnalysisSca: Datadog.Path.V2.StaticAnalysisSca { .init(contract: contract) }
}
