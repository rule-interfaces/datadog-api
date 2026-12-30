public import Coder
public import Datadog_Types_1
public import Datadog_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct MetricMetadataAttributes: Hashable, Sendable, JSON.Coded {
        public var historicalMetricsEnabled: Bool
        public var includePercentiles: Bool
        public var origin: Datadog.MetricMetadataOrigin
        public var description: String?
        public var integration: String?
        public var lastConfiguredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metricType: String?
        public var perUnit: Datadog.MetricMetadataUnit?
        public var shortName: String?
        public var source: String?
        public var statsdInterval: Int64?
        public var unit: Datadog.MetricMetadataUnit?

        public init(
            historicalMetricsEnabled: Bool,
            includePercentiles: Bool,
            origin: Datadog.MetricMetadataOrigin,
            description: String? = nil,
            integration: String? = nil,
            lastConfiguredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metricType: String? = nil,
            perUnit: Datadog.MetricMetadataUnit? = nil,
            shortName: String? = nil,
            source: String? = nil,
            statsdInterval: Int64? = nil,
            unit: Datadog.MetricMetadataUnit? = nil
        ) {
            self.historicalMetricsEnabled = historicalMetricsEnabled
            self.includePercentiles = includePercentiles
            self.origin = origin
            self.description = description
            self.integration = integration
            self.lastConfiguredAt = lastConfiguredAt
            self.metricType = metricType
            self.perUnit = perUnit
            self.shortName = shortName
            self.source = source
            self.statsdInterval = statsdInterval
            self.unit = unit
        }
    }
}
