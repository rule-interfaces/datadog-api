public import Byte
public import Datadog_Calls_1
import Datadog_Contracts_19

extension Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer {
    public struct File: Sendable {
        package let contract: DatadogContracts.API
        package let file: String
    }
}

extension Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer {
    public func file(_ file: String) -> Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer.File { .init(contract: contract, file: file) }
}

extension Datadog.Path.V2.StaticAnalysis.StaticAnalysisServer.File {
    public func get() async throws(Datadog.Failure) -> [Byte] { try await self.contract.v2.staticAnalysis.staticAnalysisServer.treeSitterWasm.get(file: self.file) }
}
