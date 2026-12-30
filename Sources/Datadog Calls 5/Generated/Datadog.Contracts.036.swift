public import Datadog_Calls_1

extension Datadog.Path.V2.StaticAnalysisSca {
    public struct Vulnerabilities: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysisSca {
    public var vulnerabilities: Datadog.Path.V2.StaticAnalysisSca.Vulnerabilities { .init(contract: contract) }
}
