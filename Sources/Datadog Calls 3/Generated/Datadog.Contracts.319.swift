public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_20

extension Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer {
    public struct Analyze: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer {
    public var analyze: Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer.Analyze { .init(contract: contract) }
}

extension Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer.Analyze {
    public func callAsFunction(data: Datadog.AnalysisRequestData, authenticationToken: String? = nil) async throws(Datadog.Failure) -> Datadog.AnalysisResponse {
        try await self.contract.v2.staticAnalysis.staticAnalysisServer.analyze(
            DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.Analyze.RequestValues.CallAsFunction(data: data, authenticationToken: authenticationToken)
        )
    }
}
