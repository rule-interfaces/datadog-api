public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_18

extension Datadog.Path.V2.StaticAnalysisSca.Dependencies {
    public struct Scan: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysisSca.Dependencies {
    public var scan: Datadog.Path.V2.StaticAnalysisSca.Dependencies.Scan { .init(contract: contract) }
}

extension Datadog.Path.V2.StaticAnalysisSca.Dependencies.Scan {
    public func create(data: Datadog.McpScanRequestData) async throws(Datadog.Failure) -> Datadog.McpScanRequestResponse {
        try await self.contract.v2.staticAnalysisSca.dependencies.scan.create(DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Scan.Request.Create(data: data))
    }
}
