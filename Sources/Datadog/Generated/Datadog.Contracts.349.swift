public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_12
public import Datadog_Types_2
public import Datadog_Types_5
public import Datadog_Types_9
public import IETF_RFC_3339
public import JSON

extension Datadog.Path.V1 {
    public struct MonitorStep: Sendable {
        package let contract: DatadogContracts.API
        package let monitorId: Int64
    }
}

extension Datadog.Path.V1 {
    public func monitor(_ monitorId: Int64) -> Datadog.Path.V1.MonitorStep { .init(contract: contract, monitorId: monitorId) }
}

extension Datadog.Path.V1.MonitorStep {
    public func get(groupStates: String? = nil, withDowntimes: Bool? = nil, withAssets: Bool? = nil) async throws(Datadog.Failure) -> Datadog.Monitor {
        try await self.contract.v1.monitor.get(
            monitorId: self.monitorId,
            DatadogContracts14.V1.Monitor.Request.GetQuery(groupStates: groupStates, withDowntimes: withDowntimes, withAssets: withAssets)
        )
    }

    public func update(
        assets: [Datadog.MonitorAsset]? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        creator: Datadog.V1Creator? = nil,
        deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        draftStatus: DatadogContracts14.V1.Monitor.Request.Update.DraftStatus? = nil,
        id: Int64? = nil,
        message: String? = nil,
        modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        multi: Bool? = nil,
        name: String? = nil,
        options: Datadog.MonitorOptions? = nil,
        overallState: DatadogContracts14.V1.Monitor.Request.Update.OverallState? = nil,
        priority: Int64? = nil,
        query: String? = nil,
        restrictedRoles: [String]? = nil,
        state: Datadog.MonitorState? = nil,
        tags: [String]? = nil,
        type: DatadogContracts14.V1.Monitor.Request.Update.TypeValue? = nil
    ) async throws(Datadog.Failure) -> Datadog.Monitor {
        try await self.contract.v1.monitor.update(
            monitorId: self.monitorId,
            DatadogContracts14.V1.Monitor.Request.Update(
                assets: assets,
                created: created,
                creator: creator,
                deleted: deleted,
                draftStatus: draftStatus,
                id: id,
                message: message,
                modified: modified,
                multi: multi,
                name: name,
                options: options,
                overallState: overallState,
                priority: priority,
                query: query,
                restrictedRoles: restrictedRoles,
                state: state,
                tags: tags,
                type: type
            )
        )
    }

    public func delete(force: String? = nil) async throws(Datadog.Failure) -> Datadog.DeletedMonitor {
        try await self.contract.v1.monitor.delete(monitorId: self.monitorId, DatadogContracts14.V1.Monitor.Request.DeleteQuery(force: force))
    }

    public func validate(
        query: String,
        type: DatadogContracts14.V1.Monitor.Request.ValidateMonitorId.TypeValue,
        assets: [Datadog.MonitorAsset]? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        creator: Datadog.V1Creator? = nil,
        deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        draftStatus: DatadogContracts14.V1.Monitor.Request.ValidateMonitorId.DraftStatus? = nil,
        id: Int64? = nil,
        matchingDowntimes: [Datadog.MatchingDowntime]? = nil,
        message: String? = nil,
        modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        multi: Bool? = nil,
        name: String? = nil,
        options: Datadog.MonitorOptions? = nil,
        overallState: DatadogContracts14.V1.Monitor.Request.ValidateMonitorId.OverallState? = nil,
        priority: Int64? = nil,
        restrictedRoles: [String]? = nil,
        state: Datadog.MonitorState? = nil,
        tags: [String]? = nil
    ) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v1.monitor.validateMonitorId(
            monitorId: self.monitorId,
            DatadogContracts14.V1.Monitor.Request.ValidateMonitorId(
                query: query,
                type: type,
                assets: assets,
                created: created,
                creator: creator,
                deleted: deleted,
                draftStatus: draftStatus,
                id: id,
                matchingDowntimes: matchingDowntimes,
                message: message,
                modified: modified,
                multi: multi,
                name: name,
                options: options,
                overallState: overallState,
                priority: priority,
                restrictedRoles: restrictedRoles,
                state: state,
                tags: tags
            )
        )
    }
}
