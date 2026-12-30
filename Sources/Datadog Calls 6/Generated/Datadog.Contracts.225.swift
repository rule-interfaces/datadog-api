public import Datadog_Calls_1
public import Datadog_Contracts_22
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_2

extension Datadog.Path.V1 {
    public struct DowntimeStep: Sendable {
        package let contract: DatadogContracts.API
        package let downtimeId: Int64
    }
}

extension Datadog.Path.V1 {
    public func downtime(_ downtimeId: Int64) -> Datadog.Path.V1.DowntimeStep { .init(contract: contract, downtimeId: downtimeId) }
}

extension Datadog.Path.V1.DowntimeStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Datadog.Failure) -> Datadog.Downtime { try await self.contract.v1.downtime.get(downtimeId: self.downtimeId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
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
        notifyEndStates: [DatadogContracts22.V1.Downtime.Request.Update.NotifyEndStates]? = nil,
        notifyEndTypes: [DatadogContracts22.V1.Downtime.Request.Update.NotifyEndTypes]? = nil,
        parentId: Int64? = nil,
        recurrence: Datadog.DowntimeRecurrence? = nil,
        scope: [String]? = nil,
        start: Int64? = nil,
        timezone: String? = nil,
        updaterId: Int32? = nil
    ) async throws(Datadog.Failure) -> Datadog.Downtime {
        try await self.contract.v1.downtime.update(
            downtimeId: self.downtimeId,
            DatadogContracts22.V1.Downtime.Request.Update(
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

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Datadog.Failure) { try await self.contract.v1.downtime.delete(downtimeId: self.downtimeId) }
}
