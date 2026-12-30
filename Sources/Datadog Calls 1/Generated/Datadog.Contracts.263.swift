import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2 {
    public struct Datasets: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var datasets: Datadog.Path.V2.Datasets { .init(contract: contract) }
}

extension Datadog.Path.V2.Datasets {
    public func list() async throws(Datadog.Failure) -> Datadog.DatasetResponseMulti { try await self.contract.v2.datasets.list() }

    public func create(data: Datadog.DatasetRequest) async throws(Datadog.Failure) -> Datadog.DatasetResponseSingle {
        try await self.contract.v2.datasets.create(DatadogContracts7.V2.Datasets.Request.Create(data: data))
    }
}
