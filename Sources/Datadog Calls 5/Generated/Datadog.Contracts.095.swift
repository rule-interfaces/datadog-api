public import Datadog_Calls_1
import Datadog_Contracts_20

extension Datadog.Path.V2.Synthetics.Tests.Fast {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Synthetics.Tests.Fast {
    public func callAsFunction(_ id: String) -> Datadog.Path.V2.Synthetics.Tests.Fast.Item { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Synthetics.Tests.Fast.Item {
    public func get() async throws(Datadog.Failure) -> Datadog.SyntheticsFastTestResult? { try await self.contract.v2.synthetics.tests.fast.get(id: self.id) }
}
