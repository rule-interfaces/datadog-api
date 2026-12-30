public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_14
public import Datadog_Types_19
public import IETF_RFC_9562

extension Datadog.Path.V2.Replay.Heatmap {
    public struct Snapshots: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Replay.Heatmap {
    public var snapshots: Datadog.Path.V2.Replay.Heatmap.Snapshots { .init(contract: contract) }
}

extension Datadog.Path.V2.Replay.Heatmap.Snapshots {
    public func list(
        filterViewName: String,
        filterDeviceType: String? = nil,
        pageLimit: Int64? = nil,
        filterApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Datadog.Failure) -> Datadog.SnapshotArray {
        try await self.contract.v2.replay.heatmap.snapshots.list(
            DatadogContracts17.V2.Replay.Heatmap.Snapshots.Request.ListQuery(
                filterViewName: filterViewName,
                filterDeviceType: filterDeviceType,
                pageLimit: pageLimit,
                filterApplicationId: filterApplicationId
            )
        )
    }

    public func create(data: Datadog.SnapshotCreateRequestData) async throws(Datadog.Failure) -> Datadog.Snapshot {
        try await self.contract.v2.replay.heatmap.snapshots.create(DatadogContracts17.V2.Replay.Heatmap.Snapshots.Request.Create(data: data))
    }
}
