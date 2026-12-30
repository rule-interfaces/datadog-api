public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineGeneratedMetric: Hashable, Sendable, JSON.Coded {
        public var include: String
        public var metricType: Datadog.ObservabilityPipelineGeneratedMetric.MetricType
        public var name: String
        public var value: Datadog.ObservabilityPipelineMetricValue
        public var groupBy: [String]?

        public init(include: String, metricType: Datadog.ObservabilityPipelineGeneratedMetric.MetricType, name: String, value: Datadog.ObservabilityPipelineMetricValue, groupBy: [String]? = nil) {
            self.include = include
            self.metricType = metricType
            self.name = name
            self.value = value
            self.groupBy = groupBy
        }
    }
}

extension Datadog.ObservabilityPipelineGeneratedMetric.MetricType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "gauge": .gauge
            case "distribution": .distribution
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .gauge: "gauge"
        case .distribution: "distribution"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineGeneratedMetric {
    public enum MetricType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case gauge
        case distribution
        case other(String)
    }
}
