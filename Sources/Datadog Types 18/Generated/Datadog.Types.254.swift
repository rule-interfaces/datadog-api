public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionCohortScope: Hashable, Sendable, JSON.Coded {
        public var target: Datadog.ProductAnalyticsRetentionCohortTarget
        public let type: Datadog.ProductAnalyticsRetentionCohortScope.TypeValue

        public init(target: Datadog.ProductAnalyticsRetentionCohortTarget) {
            self.target = target
            self.type = .cohort
        }

        private init(target: Datadog.ProductAnalyticsRetentionCohortTarget, type: Datadog.ProductAnalyticsRetentionCohortScope.TypeValue) {
            self.target = target
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsRetentionCohortScope.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsRetentionCohortScope {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cohort
    }
}
