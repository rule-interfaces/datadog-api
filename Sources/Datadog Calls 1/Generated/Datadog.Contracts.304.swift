import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_20

extension Datadog.Path.V2.Dora.Failures {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let failureId: String
    }
}

extension Datadog.Path.V2.Dora.Failures {
    public func callAsFunction(_ failureId: String) -> Datadog.Path.V2.Dora.Failures.Item { .init(contract: contract, failureId: failureId) }
}

extension Datadog.Path.V2.Dora.Failures.Item {
    public func get() async throws(Datadog.Failure) -> Datadog.DORAFailureFetchResponse { try await self.contract.v2.dora.failures.get(failureId: self.failureId) }
}
