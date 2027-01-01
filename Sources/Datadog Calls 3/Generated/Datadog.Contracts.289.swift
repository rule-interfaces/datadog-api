public import Datadog_Calls_1

extension Datadog.Path.V2.StaticAnalysisSca {
    public struct Licenses: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysisSca {
    public var licenses: Datadog.Path.V2.StaticAnalysisSca.Licenses { .init(contract: contract) }
}
