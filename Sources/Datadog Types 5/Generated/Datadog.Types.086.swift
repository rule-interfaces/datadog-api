public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricEstimateAttributes: Hashable, Sendable, JSON.Coded {
        public var estimateType: Datadog.MetricEstimateAttributes.EstimateType?
        public var estimatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var estimatedOutputSeries: Int64?

        public init(estimateType: Datadog.MetricEstimateAttributes.EstimateType? = nil, estimatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, estimatedOutputSeries: Int64? = nil) {
            self.estimateType = estimateType
            self.estimatedAt = estimatedAt
            self.estimatedOutputSeries = estimatedOutputSeries
        }
    }
}

extension Datadog.MetricEstimateAttributes.EstimateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count_or_gauge": .countOrGauge
            case "distribution": .distribution
            case "percentile": .percentile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .countOrGauge: "count_or_gauge"
        case .distribution: "distribution"
        case .percentile: "percentile"
        case .other(let value): value
        }
    }
}

extension Datadog.MetricEstimateAttributes {
    public enum EstimateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case countOrGauge
        case distribution
        case percentile
        case other(String)
    }
}
