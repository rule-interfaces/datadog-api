public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_21

extension Datadog.Path.V2.StaticAnalysisSca.Licenses {
    public struct List: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.StaticAnalysisSca.Licenses {
    public var list: Datadog.Path.V2.StaticAnalysisSca.Licenses.List { .init(contract: contract) }
}

extension Datadog.Path.V2.StaticAnalysisSca.Licenses.List {
    public func callAsFunction() async throws(Datadog.Failure) -> Datadog.LicensesListResponse { try await self.contract.v2.staticAnalysisSca.licenses.list() }
}
