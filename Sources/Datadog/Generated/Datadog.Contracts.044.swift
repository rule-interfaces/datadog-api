public import Datadog_Calls_1
import Datadog_Contracts_1
public import Datadog_Types_22

extension Datadog.Path.V2.Case {
    public struct Watchers: Sendable {
        package let contract: DatadogContracts.API
        package let caseId: String
    }
}

extension Datadog.Path.V2.Case {
    public var watchers: Datadog.Path.V2.Case.Watchers { .init(contract: contract, caseId: caseId) }
}

extension Datadog.Path.V2.Case.Watchers {
    public func list() async throws(Datadog.Failure) -> Datadog.CaseWatchersResponse { try await self.contract.v2.casesValue.watchers.list(caseId: self.caseId) }
}
