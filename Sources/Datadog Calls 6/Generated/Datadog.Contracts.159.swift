public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_23
public import Datadog_Types_12
public import Datadog_Types_5
public import Datadog_Types_9
public import IETF_RFC_3339

extension Datadog.Path.V1 {
    public struct Monitor: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var monitor: Datadog.Path.V1.Monitor { .init(contract: contract) }
}

extension Datadog.Path.V1.Monitor {
    public func list(
        groupStates: String? = nil,
        name: String? = nil,
        tags: String? = nil,
        monitorTags: String? = nil,
        withDowntimes: Bool? = nil,
        idOffset: Int64? = nil,
        page: Int64? = nil,
        pageSize: Int32? = nil
    ) async throws(Datadog.Failure) -> [Datadog.Monitor] {
        try await self.contract.v1.monitor.list(
            DatadogContracts23.V1.Monitor.Request.ListQuery(
                groupStates: groupStates,
                name: name,
                tags: tags,
                monitorTags: monitorTags,
                withDowntimes: withDowntimes,
                idOffset: idOffset,
                page: page,
                pageSize: pageSize
            )
        )
    }

    public func create(
        query: String,
        type: DatadogContracts23.V1.Monitor.Request.Create.TypeValue,
        assets: [Datadog.MonitorAsset]? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        creator: Datadog.V1Creator? = nil,
        deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        draftStatus: DatadogContracts23.V1.Monitor.Request.Create.DraftStatus? = nil,
        id: Int64? = nil,
        matchingDowntimes: [Datadog.MatchingDowntime]? = nil,
        message: String? = nil,
        modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        multi: Bool? = nil,
        name: String? = nil,
        options: Datadog.MonitorOptions? = nil,
        overallState: DatadogContracts23.V1.Monitor.Request.Create.OverallState? = nil,
        priority: Int64? = nil,
        restrictedRoles: [String]? = nil,
        state: Datadog.MonitorState? = nil,
        tags: [String]? = nil
    ) async throws(Datadog.Failure) -> Datadog.Monitor {
        try await self.contract.v1.monitor.create(
            DatadogContracts23.V1.Monitor.Request.Create(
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
