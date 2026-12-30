public import Coder
public import Datadog_Types_1
public import Datadog_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagConfigurationAttributes: Hashable, Sendable, JSON.Coded {
        public var aggregations: [Datadog.MetricCustomAggregation]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var excludeTagsMode: Bool?
        public var includePercentiles: Bool?
        public var metricType: Datadog.MetricTagConfigurationAttributes.MetricType?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tags: [String]?

        public init(
            aggregations: [Datadog.MetricCustomAggregation]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            excludeTagsMode: Bool? = nil,
            includePercentiles: Bool? = nil,
            metricType: Datadog.MetricTagConfigurationAttributes.MetricType? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tags: [String]? = nil
        ) {
            self.aggregations = aggregations
            self.createdAt = createdAt
            self.excludeTagsMode = excludeTagsMode
            self.includePercentiles = includePercentiles
            self.metricType = metricType
            self.modifiedAt = modifiedAt
            self.tags = tags
        }
    }
}

extension Datadog.MetricTagConfigurationAttributes.MetricType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gauge": .gauge
            case "count": .count
            case "rate": .rate
            case "distribution": .distribution
            case "exponential_histogram": .exponentialHistogram
            case "explicit_histogram": .explicitHistogram
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gauge: "gauge"
        case .count: "count"
        case .rate: "rate"
        case .distribution: "distribution"
        case .exponentialHistogram: "exponential_histogram"
        case .explicitHistogram: "explicit_histogram"
        case .other(let value): value
        }
    }
}

extension Datadog.MetricTagConfigurationAttributes {
    public enum MetricType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gauge
        case count
        case rate
        case distribution
        case exponentialHistogram
        case explicitHistogram
        case other(String)
    }
}
