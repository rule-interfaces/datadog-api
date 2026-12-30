public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMExclusionFiltersResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RUMExclusionFilterData]?

        public init(data: [Datadog.RUMExclusionFilterData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMExclusionFilterResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMExclusionFilterData?

        public init(data: Datadog.RUMExclusionFilterData? = nil) {
            self.data = data
        }
    }
}
