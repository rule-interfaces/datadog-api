public import Datadog_Types_1
public import Datadog_Types_12
public import JSON

extension Datadog {
    public enum MetricVolumes: Hashable, Sendable, JSON.Coded {
        indirect case metricDistinctVolume(Datadog.MetricDistinctVolume)
        indirect case metricIngestedIndexedVolume(Datadog.MetricIngestedIndexedVolume)
        case other(JSON)
    }
}

extension Datadog.MetricVolumes {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("distinct_metric_volumes") { return .metricDistinctVolume(try Datadog.MetricDistinctVolume.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("metric_volumes") { return .metricIngestedIndexedVolume(try Datadog.MetricIngestedIndexedVolume.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metricDistinctVolume(let value): try Datadog.MetricDistinctVolume.coder.json(value)
                case .metricIngestedIndexedVolume(let value): try Datadog.MetricIngestedIndexedVolume.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
