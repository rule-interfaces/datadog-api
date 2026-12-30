public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionFiltersResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RUMRetentionFilterData]?

        public init(data: [Datadog.RUMRetentionFilterData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionFilterResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMRetentionFilterData?

        public init(data: Datadog.RUMRetentionFilterData? = nil) {
            self.data = data
        }
    }
}
