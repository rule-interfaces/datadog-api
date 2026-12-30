public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_22
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagSuggestionResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FeatureFlagSuggestion

        public init(data: Datadog.FeatureFlagSuggestion) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SavedFiltersListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SavedFilterSummaryData]
        public var meta: Datadog.SavedFiltersListMeta?

        public init(data: [Datadog.SavedFilterSummaryData], meta: Datadog.SavedFiltersListMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
