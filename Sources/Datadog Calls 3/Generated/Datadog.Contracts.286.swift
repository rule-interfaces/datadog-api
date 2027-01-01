public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_24

extension Datadog.Path.V2.StaticAnalysisSca {
    public struct Dependencies: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysisSca {
    public var dependencies: Datadog.Path.V2.StaticAnalysisSca.Dependencies { .init(contract: contract) }
}

extension Datadog.Path.V2.StaticAnalysisSca.Dependencies {
    public func create(data: Datadog.ScaRequestData? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.staticAnalysisSca.dependencies.create(DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Request.Create(data: data))
    }
}
