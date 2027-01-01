import Datadog_Contracts_3
public import Datadog_Types

extension Datadog.Path.V2.Dora.Failure {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let failureId: String
    }
}

extension Datadog.Path.V2.Dora.Failure {
    public func callAsFunction(_ failureId: String) -> Datadog.Path.V2.Dora.Failure.Item { .init(contract: contract, failureId: failureId) }
}

extension Datadog.Path.V2.Dora.Failure.Item {
    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.dora.failure.delete(failureId: self.failureId) }
}
