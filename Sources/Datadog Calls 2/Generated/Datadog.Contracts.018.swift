public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_9
public import Datadog_Types_16
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct FeatureFlags: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var featureFlags: Datadog.Path.V2.FeatureFlags { .init(contract: contract) }
}

extension Datadog.Path.V2.FeatureFlags {
    public func list(
        key: String? = nil,
        isArchived: Bool? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        tags: [String]? = nil,
        teams: [String]? = nil,
        productionStatus: [DatadogContracts9.V2.FeatureFlags.Request.ListQuery.ProductionStatus]? = nil,
        distributionChannel: DatadogContracts9.V2.FeatureFlags.Request.ListQuery.DistributionChannel? = nil,
        search: String? = nil,
        valueType: [DatadogContracts9.V2.FeatureFlags.Request.ListQuery.ValueType]? = nil,
        createdBy: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        flagIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        stalenessStatus: DatadogContracts9.V2.FeatureFlags.Request.ListQuery.StalenessStatus? = nil,
        savedFilterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sort: String? = nil,
        pageLimit: Int64? = nil,
        pageOffset: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListFeatureFlagsResponse {
        try await self.contract.v2.featureFlags.list(
            DatadogContracts9.V2.FeatureFlags.Request.ListQuery(
                key: key,
                isArchived: isArchived,
                limit: limit,
                offset: offset,
                tags: tags,
                teams: teams,
                productionStatus: productionStatus,
                distributionChannel: distributionChannel,
                search: search,
                valueType: valueType,
                createdBy: createdBy,
                flagIds: flagIds,
                stalenessStatus: stalenessStatus,
                savedFilterId: savedFilterId,
                sort: sort,
                pageLimit: pageLimit,
                pageOffset: pageOffset
            )
        )
    }

    public func create(
        data: Datadog.CreateFeatureFlagData,
        creationSource: DatadogContracts9.V2.FeatureFlags.Request.CreateQuery.CreationSource? = nil
    ) async throws(Datadog.Failure) -> Datadog.FeatureFlagResponse {
        try await self.contract.v2.featureFlags.create(
            DatadogContracts9.V2.FeatureFlags.Request.CreateQuery(creationSource: creationSource),
            DatadogContracts9.V2.FeatureFlags.Request.Create(data: data)
        )
    }
}
