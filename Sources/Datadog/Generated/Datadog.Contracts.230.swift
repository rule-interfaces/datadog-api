public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_2

extension Datadog.Path.V1 {
    public struct Downtime: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var downtime: Datadog.Path.V1.Downtime { .init(contract: contract) }
}

extension Datadog.Path.V1.Downtime {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(currentOnly: Bool? = nil, withCreator: Bool? = nil) async throws(Datadog.Failure) -> [Datadog.Downtime] {
        try await self.contract.v1.downtime.list(DatadogContracts14.V1.Downtime.Request.ListQuery(currentOnly: currentOnly, withCreator: withCreator))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        active: Bool? = nil,
        activeChild: Datadog.DowntimeChild? = nil,
        canceled: Int64? = nil,
        creatorId: Int32? = nil,
        disabled: Bool? = nil,
        downtimeType: Int32? = nil,
        end: Int64? = nil,
        id: Int64? = nil,
        message: String? = nil,
        monitorId: Int64? = nil,
        monitorTags: [String]? = nil,
        muteFirstRecoveryNotification: Bool? = nil,
        notifyEndStates: [DatadogContracts14.V1.Downtime.Request.Create.NotifyEndStates]? = nil,
        notifyEndTypes: [DatadogContracts14.V1.Downtime.Request.Create.NotifyEndTypes]? = nil,
        parentId: Int64? = nil,
        recurrence: Datadog.DowntimeRecurrence? = nil,
        scope: [String]? = nil,
        start: Int64? = nil,
        timezone: String? = nil,
        updaterId: Int32? = nil
    ) async throws(Datadog.Failure) -> Datadog.Downtime {
        try await self.contract.v1.downtime.create(
            DatadogContracts14.V1.Downtime.Request.Create(
                active: active,
                activeChild: activeChild,
                canceled: canceled,
                creatorId: creatorId,
                disabled: disabled,
                downtimeType: downtimeType,
                end: end,
                id: id,
                message: message,
                monitorId: monitorId,
                monitorTags: monitorTags,
                muteFirstRecoveryNotification: muteFirstRecoveryNotification,
                notifyEndStates: notifyEndStates,
                notifyEndTypes: notifyEndTypes,
                parentId: parentId,
                recurrence: recurrence,
                scope: scope,
                start: start,
                timezone: timezone,
                updaterId: updaterId
            )
        )
    }
}
