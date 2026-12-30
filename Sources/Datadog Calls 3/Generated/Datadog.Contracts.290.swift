public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.Replay.Heatmap {
    public struct Snapshot: Sendable {
        package let contract: DatadogContracts.API
        package let snapshotId: String
    }
}

extension Datadog.Path.V2.Replay.Heatmap {
    public func snapshot(_ snapshotId: String) -> Datadog.Path.V2.Replay.Heatmap.Snapshot { .init(contract: contract, snapshotId: snapshotId) }
}

extension Datadog.Path.V2.Replay.Heatmap.Snapshot {
    public func update(data: Datadog.SnapshotUpdateRequestData) async throws(Datadog.Failure) -> Datadog.Snapshot {
        try await self.contract.v2.replay.heatmap.snapshots.update(snapshotId: self.snapshotId, DatadogContracts17.V2.Replay.Heatmap.Snapshots.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.replay.heatmap.snapshots.delete(snapshotId: self.snapshotId) }
}
