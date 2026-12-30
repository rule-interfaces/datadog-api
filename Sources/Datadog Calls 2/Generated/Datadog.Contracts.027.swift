public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_21
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.FeatureFlags {
    public struct SavedFilter: Sendable {
        package let contract: DatadogContracts.API
        package let savedFilterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.FeatureFlags {
    public func savedFilter(_ savedFilterId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.FeatureFlags.SavedFilter { .init(contract: contract, savedFilterId: savedFilterId) }
}

extension Datadog.Path.V2.FeatureFlags.SavedFilter {
    public func get() async throws(Datadog.Failure) -> Datadog.SavedFilterResponse { try await self.contract.v2.featureFlags.savedFilters.get(savedFilterId: self.savedFilterId) }

    public func update(data: Datadog.PatchSavedFilterData) async throws(Datadog.Failure) -> Datadog.SavedFilterResponse {
        try await self.contract.v2.featureFlags.savedFilters.update(savedFilterId: self.savedFilterId, DatadogContracts9.V2.FeatureFlags.SavedFilters.Request.Update(data: data))
    }

    public func archive() async throws(Datadog.Failure) { try await self.contract.v2.featureFlags.savedFilters.archive(savedFilterId: self.savedFilterId) }
}
