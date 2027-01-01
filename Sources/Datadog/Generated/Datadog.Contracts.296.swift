public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_23
public import Datadog_Types_6
public import Datadog_Types_7

extension Datadog.Path.V1 {
    public struct Slo: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var slo: Datadog.Path.V1.Slo { .init(contract: contract) }
}

extension Datadog.Path.V1.Slo {
    public func list(
        ids: String? = nil,
        query: String? = nil,
        tagsQuery: String? = nil,
        metricsQuery: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        isDeleted: Bool? = nil
    ) async throws(Datadog.Failure) -> Datadog.SLOListResponse {
        try await self.contract.v1.slo.list(
            DatadogContracts14.V1.Slo.Request.ListQuery(ids: ids, query: query, tagsQuery: tagsQuery, metricsQuery: metricsQuery, limit: limit, offset: offset, isDeleted: isDeleted)
        )
    }

    public func create(
        name: String,
        thresholds: [Datadog.SLOThreshold],
        type: DatadogContracts14.V1.Slo.Request.Create.TypeValue,
        description: String? = nil,
        groups: [String]? = nil,
        monitorIds: [Int64]? = nil,
        query: Datadog.ServiceLevelObjectiveQuery? = nil,
        sliSpecification: Datadog.SLOSliSpec? = nil,
        tags: [String]? = nil,
        targetThreshold: Double? = nil,
        timeframe: DatadogContracts14.V1.Slo.Request.Create.Timeframe? = nil,
        warningThreshold: Double? = nil
    ) async throws(Datadog.Failure) -> Datadog.SLOListResponse {
        try await self.contract.v1.slo.create(
            DatadogContracts14.V1.Slo.Request.Create(
                name: name,
                thresholds: thresholds,
                type: type,
                description: description,
                groups: groups,
                monitorIds: monitorIds,
                query: query,
                sliSpecification: sliSpecification,
                tags: tags,
                targetThreshold: targetThreshold,
                timeframe: timeframe,
                warningThreshold: warningThreshold
            )
        )
    }
}
