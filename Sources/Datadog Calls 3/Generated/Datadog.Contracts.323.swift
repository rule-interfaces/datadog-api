public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_18

extension Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer {
    public struct Language: Sendable {
        package let contract: DatadogContracts.API
        package let language: String
    }
}

extension Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer {
    public func language(_ language: String) -> Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer.Language { .init(contract: contract, language: language) }
}

extension Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer.Language {
    public func get() async throws(Datadog.Failure) -> Datadog.NodeTypesResponse { try await self.contract.v2.staticAnalysis.staticAnalysisServer.nodeTypes.get(language: self.language) }
}
