public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2.FeatureFlags {
    public struct SavedFilters: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.FeatureFlags {
    public var savedFilters: Datadog.Path.V2.FeatureFlags.SavedFilters { .init(contract: contract) }
}

extension Datadog.Path.V2.FeatureFlags.SavedFilters {
    public func list(search: String? = nil, offset: Int64? = nil, includeArchived: Bool? = nil, includeRules: Bool? = nil) async throws(Datadog.Failure) -> Datadog.SavedFiltersListResponse {
        try await self.contract.v2.featureFlags.savedFilters.list(
            DatadogContracts9.V2.FeatureFlags.SavedFilters.Request.ListQuery(search: search, offset: offset, includeArchived: includeArchived, includeRules: includeRules)
        )
    }

    public func create(data: Datadog.CreateSavedFilterData) async throws(Datadog.Failure) -> Datadog.SavedFilterResponse {
        try await self.contract.v2.featureFlags.savedFilters.create(DatadogContracts9.V2.FeatureFlags.SavedFilters.Request.Create(data: data))
    }
}
