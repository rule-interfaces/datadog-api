public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagAggregationEstimateAttributes: Hashable, Sendable, JSON.Coded {
        public var excludeTagsMode: Bool
        public var status: Datadog.MetricTagAggregationEstimateAttributes.Status
        public var tags: [String]
        public var currentIngestedCardinality: Int64?
        public var estimatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var estimatedIngestedCardinality: Int64?
        public var estimatedReductionRatio: Double?
        public var metricType: String?

        public init(
            excludeTagsMode: Bool,
            status: Datadog.MetricTagAggregationEstimateAttributes.Status,
            tags: [String],
            currentIngestedCardinality: Int64? = nil,
            estimatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            estimatedIngestedCardinality: Int64? = nil,
            estimatedReductionRatio: Double? = nil,
            metricType: String? = nil
        ) {
            self.excludeTagsMode = excludeTagsMode
            self.status = status
            self.tags = tags
            self.currentIngestedCardinality = currentIngestedCardinality
            self.estimatedAt = estimatedAt
            self.estimatedIngestedCardinality = estimatedIngestedCardinality
            self.estimatedReductionRatio = estimatedReductionRatio
            self.metricType = metricType
        }
    }
}

extension Datadog.MetricTagAggregationEstimateAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ok": .ok
            case "unsupported_metric_type": .unsupportedMetricType
            case "no_tag_configuration": .noTagConfiguration
            case "recently_configured": .recentlyConfigured
            case "no_ingested_volume": .noIngestedVolume
            case "no_cardinality_data": .noCardinalityData
            case "metric_not_found": .metricNotFound
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "ok"
        case .unsupportedMetricType: "unsupported_metric_type"
        case .noTagConfiguration: "no_tag_configuration"
        case .recentlyConfigured: "recently_configured"
        case .noIngestedVolume: "no_ingested_volume"
        case .noCardinalityData: "no_cardinality_data"
        case .metricNotFound: "metric_not_found"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Datadog.MetricTagAggregationEstimateAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case unsupportedMetricType
        case noTagConfiguration
        case recentlyConfigured
        case noIngestedVolume
        case noCardinalityData
        case metricNotFound
        case error
        case other(String)
    }
}
