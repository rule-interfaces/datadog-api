public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_12
public import Datadog_Types_5
public import Datadog_Types_9
public import IETF_RFC_3339
public import JSON

extension Datadog.Path.V1.Monitor {
    public struct Validate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Monitor {
    public var validate: Datadog.Path.V1.Monitor.Validate { .init(contract: contract) }
}

extension Datadog.Path.V1.Monitor.Validate {
    public func callAsFunction(
        query: String,
        type: DatadogContracts14.V1.Monitor.Validate.RequestValues.CallAsFunction.TypeValue,
        assets: [Datadog.MonitorAsset]? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        creator: Datadog.V1Creator? = nil,
        deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        draftStatus: DatadogContracts14.V1.Monitor.Validate.RequestValues.CallAsFunction.DraftStatus? = nil,
        id: Int64? = nil,
        matchingDowntimes: [Datadog.MatchingDowntime]? = nil,
        message: String? = nil,
        modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        multi: Bool? = nil,
        name: String? = nil,
        options: Datadog.MonitorOptions? = nil,
        overallState: DatadogContracts14.V1.Monitor.Validate.RequestValues.CallAsFunction.OverallState? = nil,
        priority: Int64? = nil,
        restrictedRoles: [String]? = nil,
        state: Datadog.MonitorState? = nil,
        tags: [String]? = nil
    ) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v1.monitor.validate(
            DatadogContracts14.V1.Monitor.Validate.RequestValues.CallAsFunction(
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
