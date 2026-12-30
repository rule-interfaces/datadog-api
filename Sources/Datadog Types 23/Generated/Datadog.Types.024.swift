public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_20
public import Datadog_Types_22
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SavedFilterResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SavedFilterData

        public init(data: Datadog.SavedFilterData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFeatureFlagsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.FeatureFlagListItem]
        public var links: Datadog.FeatureFlagsPaginationLinks?
        public var meta: Datadog.FeatureFlagsPaginationMeta?

        public init(data: [Datadog.FeatureFlagListItem], links: Datadog.FeatureFlagsPaginationLinks? = nil, meta: Datadog.FeatureFlagsPaginationMeta? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
