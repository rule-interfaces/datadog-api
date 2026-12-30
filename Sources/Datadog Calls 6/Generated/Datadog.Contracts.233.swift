public import Datadog_Calls_1
public import Datadog_Contracts_23
public import Datadog_Types_23
public import Datadog_Types_6
public import Datadog_Types_7
public import Datadog_Types_9

extension Datadog.Path.V1 {
    public struct SloStep: Sendable {
        package let contract: DatadogContracts.API
        package let sloId: String
    }
}

extension Datadog.Path.V1 {
    public func slo(_ sloId: String) -> Datadog.Path.V1.SloStep { .init(contract: contract, sloId: sloId) }
}

extension Datadog.Path.V1.SloStep {
    public func get(withConfiguredAlertIds: Bool? = nil) async throws(Datadog.Failure) -> Datadog.SLOResponse {
        try await self.contract.v1.slo.get(sloId: self.sloId, DatadogContracts23.V1.Slo.Request.GetQuery(withConfiguredAlertIds: withConfiguredAlertIds))
    }

    public func replace(
        name: String,
        thresholds: [Datadog.SLOThreshold],
        type: DatadogContracts23.V1.Slo.Request.Replace.TypeValue,
        createdAt: Int64? = nil,
        creator: Datadog.V1Creator? = nil,
        description: String? = nil,
        groups: [String]? = nil,
        id: String? = nil,
        modifiedAt: Int64? = nil,
        monitorIds: [Int64]? = nil,
        monitorTags: [String]? = nil,
        query: Datadog.ServiceLevelObjectiveQuery? = nil,
        sliSpecification: Datadog.SLOSliSpec? = nil,
        tags: [String]? = nil,
        targetThreshold: Double? = nil,
        timeframe: DatadogContracts23.V1.Slo.Request.Replace.Timeframe? = nil,
        warningThreshold: Double? = nil
    ) async throws(Datadog.Failure) -> Datadog.SLOListResponse {
        try await self.contract.v1.slo.replace(
            sloId: self.sloId,
            DatadogContracts23.V1.Slo.Request.Replace(
                name: name,
                thresholds: thresholds,
                type: type,
                createdAt: createdAt,
                creator: creator,
                description: description,
                groups: groups,
                id: id,
                modifiedAt: modifiedAt,
                monitorIds: monitorIds,
                monitorTags: monitorTags,
                query: query,
                sliSpecification: sliSpecification,
                tags: tags,
                targetThreshold: targetThreshold,
                timeframe: timeframe,
                warningThreshold: warningThreshold
            )
        )
    }

    public func delete(force: String? = nil) async throws(Datadog.Failure) -> Datadog.SLODeleteResponse {
        try await self.contract.v1.slo.delete(sloId: self.sloId, DatadogContracts23.V1.Slo.Request.DeleteQuery(force: force))
    }
}
