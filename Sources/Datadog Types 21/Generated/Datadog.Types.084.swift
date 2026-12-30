public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMPermanentRetentionFiltersResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RUMPermanentRetentionFilterData]?

        public init(data: [Datadog.RUMPermanentRetentionFilterData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMPermanentRetentionFilterResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMPermanentRetentionFilterData?

        public init(data: Datadog.RUMPermanentRetentionFilterData? = nil) {
            self.data = data
        }
    }
}
