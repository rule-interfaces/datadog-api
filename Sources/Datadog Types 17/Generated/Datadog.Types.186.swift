public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceInsightAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var displayName: String
        public var product: String
        public var subProduct: String
        public var timeRange: String
        public var unitName: String
        public var auditQuery: Datadog.GovernanceInsightAuditQuery?
        public var eventQuery: Datadog.GovernanceInsightEventQuery?
        public var metricQuery: Datadog.GovernanceInsightMetricQuery?
        public var percentageQuery: Datadog.GovernanceInsightPercentageQuery?
        public var queryConfig: Datadog.GovernanceInsightQueryConfig?
        public var usageQuery: Datadog.GovernanceInsightUsageQuery?

        public init(
            description: String,
            displayName: String,
            product: String,
            subProduct: String,
            timeRange: String,
            unitName: String,
            auditQuery: Datadog.GovernanceInsightAuditQuery? = nil,
            eventQuery: Datadog.GovernanceInsightEventQuery? = nil,
            metricQuery: Datadog.GovernanceInsightMetricQuery? = nil,
            percentageQuery: Datadog.GovernanceInsightPercentageQuery? = nil,
            queryConfig: Datadog.GovernanceInsightQueryConfig? = nil,
            usageQuery: Datadog.GovernanceInsightUsageQuery? = nil
        ) {
            self.description = description
            self.displayName = displayName
            self.product = product
            self.subProduct = subProduct
            self.timeRange = timeRange
            self.unitName = unitName
            self.auditQuery = auditQuery
            self.eventQuery = eventQuery
            self.metricQuery = metricQuery
            self.percentageQuery = percentageQuery
            self.queryConfig = queryConfig
            self.usageQuery = usageQuery
        }
    }
}
