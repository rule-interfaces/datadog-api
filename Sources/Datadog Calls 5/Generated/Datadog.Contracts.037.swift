public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_14
public import Datadog_Types_24

extension Datadog.Path.V2.StaticAnalysisSca.Vulnerabilities {
    public struct ResolveVulnerableSymbols: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysisSca.Vulnerabilities {
    public var resolveVulnerableSymbols: Datadog.Path.V2.StaticAnalysisSca.Vulnerabilities.ResolveVulnerableSymbols { .init(contract: contract) }
}

extension Datadog.Path.V2.StaticAnalysisSca.Vulnerabilities.ResolveVulnerableSymbols {
    public func callAsFunction(data: Datadog.ResolveVulnerableSymbolsRequestData? = nil) async throws(Datadog.Failure) -> Datadog.ResolveVulnerableSymbolsResponse {
        try await self.contract.v2.staticAnalysisSca.vulnerabilities.resolveVulnerableSymbols(
            DatadogContracts19.V2.StaticAnalysisSca.Vulnerabilities.ResolveVulnerableSymbols.RequestValues.CallAsFunction(data: data)
        )
    }
}
