public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionReturnPeriodScope: Hashable, Sendable, JSON.Coded {
        public var target: Datadog.ProductAnalyticsRetentionIndexTarget
        public let type: Datadog.ProductAnalyticsRetentionReturnPeriodScope.TypeValue

        public init(target: Datadog.ProductAnalyticsRetentionIndexTarget) {
            self.target = target
            self.type = .returnPeriod
        }

        private init(target: Datadog.ProductAnalyticsRetentionIndexTarget, type: Datadog.ProductAnalyticsRetentionReturnPeriodScope.TypeValue) {
            self.target = target
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsRetentionReturnPeriodScope.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsRetentionReturnPeriodScope {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case returnPeriod = "return_period"
    }
}
