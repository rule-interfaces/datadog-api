public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagConfigurationCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var metricType: Datadog.MetricTagConfigurationCreateAttributes.MetricType
        public var tags: [String]
        public var aggregations: [Datadog.MetricCustomAggregation]?
        public var excludeTagsMode: Bool?
        public var includePercentiles: Bool?

        public init(
            metricType: Datadog.MetricTagConfigurationCreateAttributes.MetricType,
            tags: [String],
            aggregations: [Datadog.MetricCustomAggregation]? = nil,
            excludeTagsMode: Bool? = nil,
            includePercentiles: Bool? = nil
        ) {
            self.metricType = metricType
            self.tags = tags
            self.aggregations = aggregations
            self.excludeTagsMode = excludeTagsMode
            self.includePercentiles = includePercentiles
        }
    }
}

extension Datadog.MetricTagConfigurationCreateAttributes.MetricType {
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

extension Datadog.MetricTagConfigurationCreateAttributes {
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
