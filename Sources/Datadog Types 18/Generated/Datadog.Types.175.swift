public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionGridResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var cohorts: [Datadog.ProductAnalyticsRetentionGridCohort]?
        public var retentionEntity: String?
        public var retentionPeriods: [Datadog.ProductAnalyticsRetentionPeriod]?
        public var unit: [Datadog.ProductAnalyticsUnit]?

        public init(
            cohorts: [Datadog.ProductAnalyticsRetentionGridCohort]? = nil,
            retentionEntity: String? = nil,
            retentionPeriods: [Datadog.ProductAnalyticsRetentionPeriod]? = nil,
            unit: [Datadog.ProductAnalyticsUnit]? = nil
        ) {
            self.cohorts = cohorts
            self.retentionEntity = retentionEntity
            self.retentionPeriods = retentionPeriods
            self.unit = unit
        }
    }
}
