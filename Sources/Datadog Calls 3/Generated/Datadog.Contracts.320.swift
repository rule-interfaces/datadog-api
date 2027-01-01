public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_11
public import Datadog_Types_23

extension Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer {
    public struct GetAst: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer {
    public var getAst: Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer.GetAst { .init(contract: contract) }
}

extension Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer.GetAst {
    public func callAsFunction(data: Datadog.GetAstRequestData, authenticationToken: String? = nil) async throws(Datadog.Failure) -> Datadog.GetAstResponse {
        try await self.contract.v2.staticAnalysis.staticAnalysisServer.getAst(
            DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.GetAst.RequestValues.CallAsFunction(data: data, authenticationToken: authenticationToken)
        )
    }
}
