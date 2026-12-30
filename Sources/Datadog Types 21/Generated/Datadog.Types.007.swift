public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFeatureFlagHistoryResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.FeatureFlagChangeEvent]
        public var links: Datadog.FeatureFlagsPaginationLinks?
        public var meta: Datadog.FeatureFlagHistoryPaginationMeta?

        public init(data: [Datadog.FeatureFlagChangeEvent], links: Datadog.FeatureFlagsPaginationLinks? = nil, meta: Datadog.FeatureFlagHistoryPaginationMeta? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
