public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMGeoIPProcessingResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMGeoIPProcessingData

        public init(data: Datadog.RUMGeoIPProcessingData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionFilterSuggestionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RUMRetentionFilterSuggestion]

        public init(data: [Datadog.RUMRetentionFilterSuggestion]) {
            self.data = data
        }
    }
}
