public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionCellScope: Hashable, Sendable, JSON.Coded {
        public var cohortTarget: Datadog.ProductAnalyticsRetentionCohortTarget
        public var returnPeriodTarget: Datadog.ProductAnalyticsRetentionIndexTarget
        public let type: Datadog.ProductAnalyticsRetentionCellScope.TypeValue

        public init(cohortTarget: Datadog.ProductAnalyticsRetentionCohortTarget, returnPeriodTarget: Datadog.ProductAnalyticsRetentionIndexTarget) {
            self.cohortTarget = cohortTarget
            self.returnPeriodTarget = returnPeriodTarget
            self.type = .cell
        }

        private init(
            cohortTarget: Datadog.ProductAnalyticsRetentionCohortTarget,
            returnPeriodTarget: Datadog.ProductAnalyticsRetentionIndexTarget,
            type: Datadog.ProductAnalyticsRetentionCellScope.TypeValue
        ) {
            self.cohortTarget = cohortTarget
            self.returnPeriodTarget = returnPeriodTarget
            self.type = type
        }
    }
}

extension Datadog.ProductAnalyticsRetentionCellScope.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProductAnalyticsRetentionCellScope {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cell
    }
}
