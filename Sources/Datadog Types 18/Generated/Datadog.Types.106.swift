public import Datadog_Types_1
public import Datadog_Types_12
public import JSON

extension Datadog {
    public enum MetricAssetResponseIncluded: Hashable, Sendable, JSON.Coded {
        indirect case metricDashboardAsset(Datadog.MetricDashboardAsset)
        indirect case metricMonitorAsset(Datadog.MetricMonitorAsset)
        indirect case metricNotebookAsset(Datadog.MetricNotebookAsset)
        indirect case metricSloAsset(Datadog.MetricSLOAsset)
        case other(JSON)
    }
}

extension Datadog.MetricAssetResponseIncluded {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("dashboards") { return .metricDashboardAsset(try Datadog.MetricDashboardAsset.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("monitors") { return .metricMonitorAsset(try Datadog.MetricMonitorAsset.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("notebooks") { return .metricNotebookAsset(try Datadog.MetricNotebookAsset.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("slos") { return .metricSloAsset(try Datadog.MetricSLOAsset.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metricDashboardAsset(let value): try Datadog.MetricDashboardAsset.coder.json(value)
                case .metricMonitorAsset(let value): try Datadog.MetricMonitorAsset.coder.json(value)
                case .metricNotebookAsset(let value): try Datadog.MetricNotebookAsset.coder.json(value)
                case .metricSloAsset(let value): try Datadog.MetricSLOAsset.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
