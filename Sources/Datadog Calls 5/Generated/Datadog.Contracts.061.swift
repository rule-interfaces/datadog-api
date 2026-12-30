public import Datadog_Calls_1

extension Datadog.Path.V2.StaticAnalysis {
    public struct Secrets: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysis {
    public var secrets: Datadog.Path.V2.StaticAnalysis.Secrets { .init(contract: contract) }
}
