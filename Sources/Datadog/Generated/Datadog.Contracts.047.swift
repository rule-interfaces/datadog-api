public import Datadog_Calls_1
import Datadog_Contracts_1

extension Datadog.Path.V2.Case {
    public struct Watcher: Sendable {
        package let contract: DatadogContracts.API
        package let caseId: String
        package let userUuid: String
    }
}

extension Datadog.Path.V2.Case {
    public func watcher(_ userUuid: String) -> Datadog.Path.V2.Case.Watcher { .init(contract: contract, caseId: caseId, userUuid: userUuid) }
}

extension Datadog.Path.V2.Case.Watcher {
    public func update() async throws(Datadog.Failure) { try await self.contract.v2.casesValue.watchers.update(caseId: self.caseId, userUuid: self.userUuid) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.casesValue.watchers.delete(caseId: self.caseId, userUuid: self.userUuid) }
}
