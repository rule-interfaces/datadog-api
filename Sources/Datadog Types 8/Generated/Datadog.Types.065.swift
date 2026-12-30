public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageTopAvgMetricsHour: Hashable, Sendable, JSON.Coded {
        public var avgMetricHour: Int64?
        public var maxMetricHour: Int64?
        public var metricCategory: Datadog.UsageTopAvgMetricsHour.MetricCategory?
        public var metricName: String?

        public init(avgMetricHour: Int64? = nil, maxMetricHour: Int64? = nil, metricCategory: Datadog.UsageTopAvgMetricsHour.MetricCategory? = nil, metricName: String? = nil) {
            self.avgMetricHour = avgMetricHour
            self.maxMetricHour = maxMetricHour
            self.metricCategory = metricCategory
            self.metricName = metricName
        }
    }
}

extension Datadog.UsageTopAvgMetricsHour.MetricCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Datadog.UsageTopAvgMetricsHour {
    public enum MetricCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case custom
        case other(String)
    }
}
