public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingNotificationRuleAggregation: Hashable, Sendable, JSON.Coded {
        public var window: Int64

        public init(window: Int64) {
            self.window = window
        }
    }
}
