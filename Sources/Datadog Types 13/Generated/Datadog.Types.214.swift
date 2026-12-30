public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionListColumn: Hashable, Sendable, JSON.Coded {
        public var field: Datadog.ProductAnalyticsRetentionListColumnField?

        public init(field: Datadog.ProductAnalyticsRetentionListColumnField? = nil) {
            self.field = field
        }
    }
}
