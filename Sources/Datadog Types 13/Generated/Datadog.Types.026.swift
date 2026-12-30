public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionFiltersOrderResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RUMRetentionFiltersOrderData]?

        public init(data: [Datadog.RUMRetentionFiltersOrderData]? = nil) {
            self.data = data
        }
    }
}
