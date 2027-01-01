public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2 {
    public struct Snapshot: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var snapshot: Datadog.Path.V2.Snapshot { .init(contract: contract) }
}

extension Datadog.Path.V2.Snapshot {
    public func create(data: Datadog.CreateSnapshotDataRequest) async throws(Datadog.Failure) -> Datadog.CreateSnapshotResponse {
        try await self.contract.v2.snapshot.create(DatadogContracts12.V2.Snapshot.Request.Create(data: data))
    }
}
