public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_11
public import Datadog_Types_15

extension Datadog.Path.V1 {
    public struct Events: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var events: Datadog.Path.V1.Events { .init(contract: contract) }
}

extension Datadog.Path.V1.Events {
    public func list(
        start: Int64,
        end: Int64,
        priority: DatadogContracts14.V1.Events.Request.ListQuery.Priority? = nil,
        sources: String? = nil,
        tags: String? = nil,
        unaggregated: Bool? = nil,
        excludeAggregate: Bool? = nil,
        page: Int32? = nil
    ) async throws(Datadog.Failure) -> Datadog.EventListResponse {
        try await self.contract.v1.events.list(
            DatadogContracts14.V1.Events.Request.ListQuery(
                start: start,
                end: end,
                priority: priority,
                sources: sources,
                tags: tags,
                unaggregated: unaggregated,
                excludeAggregate: excludeAggregate,
                page: page
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        text: String,
        title: String,
        aggregationKey: String? = nil,
        alertType: DatadogContracts14.V1.Events.Request.Create.AlertType? = nil,
        dateHappened: Int64? = nil,
        deviceName: String? = nil,
        host: String? = nil,
        priority: DatadogContracts14.V1.Events.Request.Create.Priority? = nil,
        relatedEventId: Int64? = nil,
        sourceTypeName: String? = nil,
        tags: [String]? = nil
    ) async throws(Datadog.Failure) -> Datadog.V1EventCreateResponse {
        try await self.contract.v1.events.create(
            DatadogContracts14.V1.Events.Request.Create(
                text: text,
                title: title,
                aggregationKey: aggregationKey,
                alertType: alertType,
                dateHappened: dateHappened,
                deviceName: deviceName,
                host: host,
                priority: priority,
                relatedEventId: relatedEventId,
                sourceTypeName: sourceTypeName,
                tags: tags
            )
        )
    }
}
