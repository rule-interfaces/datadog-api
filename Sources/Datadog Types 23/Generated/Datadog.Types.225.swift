public import Datadog_Types_1
public import Datadog_Types_21
public import JSON

extension Datadog {
    public enum MetricsAndMetricTagConfigurations: Hashable, Sendable, JSON.Coded {
        indirect case metric(Datadog.Metric)
        indirect case metricTagConfiguration(Datadog.MetricTagConfiguration)
        indirect case generatedMetric(Datadog.GeneratedMetric)
        case other(JSON)
    }
}

extension Datadog.MetricsAndMetricTagConfigurations {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("generated_metric") { return .generatedMetric(try Datadog.GeneratedMetric.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("metrics") { return .metric(try Datadog.Metric.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("manage_tags") { return .metricTagConfiguration(try Datadog.MetricTagConfiguration.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metric(let value): try Datadog.Metric.coder.json(value)
                case .metricTagConfiguration(let value): try Datadog.MetricTagConfiguration.coder.json(value)
                case .generatedMetric(let value): try Datadog.GeneratedMetric.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
