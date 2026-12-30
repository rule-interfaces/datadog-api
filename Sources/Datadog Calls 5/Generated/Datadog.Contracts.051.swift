public import Datadog_Calls_1

extension Datadog.Path.V2.StaticAnalysis {
    public struct Custom: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysis {
    public var custom: Datadog.Path.V2.StaticAnalysis.Custom { .init(contract: contract) }
}
