public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import Datadog_Types_5
public import Datadog_Types_6
public import Datadog_Types_7
public import JSON

extension Datadog {
    public enum TimeseriesQuery: Hashable, Sendable, JSON.Coded {
        indirect case metricsTimeseriesQuery(Datadog.MetricsTimeseriesQuery)
        indirect case eventsTimeseriesQuery(Datadog.EventsTimeseriesQuery)
        indirect case apmResourceStatsQuery(Datadog.ApmResourceStatsQuery)
        indirect case apmMetricsQuery(Datadog.ApmMetricsQuery)
        indirect case apmDependencyStatsQuery(Datadog.ApmDependencyStatsQuery)
        indirect case sloQuery(Datadog.SloQuery)
        indirect case processTimeseriesQuery(Datadog.ProcessTimeseriesQuery)
        indirect case containerTimeseriesQuery(Datadog.ContainerTimeseriesQuery)
        case other(JSON)
    }
}

extension Datadog.TimeseriesQuery {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["data_source"] == .string("apm_dependency_stats") { return .apmDependencyStatsQuery(try Datadog.ApmDependencyStatsQuery.coder.parse(json: json)) }
                if json.isObject && json["data_source"] == .string("apm_resource_stats") { return .apmResourceStatsQuery(try Datadog.ApmResourceStatsQuery.coder.parse(json: json)) }
                if json.isObject && json["data_source"] == .string("apm_metrics") { return .apmMetricsQuery(try Datadog.ApmMetricsQuery.coder.parse(json: json)) }
                if json.isObject && json["data_source"] == .string("slo") { return .sloQuery(try Datadog.SloQuery.coder.parse(json: json)) }
                if json.isObject && json["data_source"] == .string("process") { return .processTimeseriesQuery(try Datadog.ProcessTimeseriesQuery.coder.parse(json: json)) }
                if json.isObject && json["data_source"] == .string("container") { return .containerTimeseriesQuery(try Datadog.ContainerTimeseriesQuery.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["data_source", "query"]) { return .metricsTimeseriesQuery(try Datadog.MetricsTimeseriesQuery.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["data_source", "compute"]) { return .eventsTimeseriesQuery(try Datadog.EventsTimeseriesQuery.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metricsTimeseriesQuery(let value): try Datadog.MetricsTimeseriesQuery.coder.json(value)
                case .eventsTimeseriesQuery(let value): try Datadog.EventsTimeseriesQuery.coder.json(value)
                case .apmResourceStatsQuery(let value): try Datadog.ApmResourceStatsQuery.coder.json(value)
                case .apmMetricsQuery(let value): try Datadog.ApmMetricsQuery.coder.json(value)
                case .apmDependencyStatsQuery(let value): try Datadog.ApmDependencyStatsQuery.coder.json(value)
                case .sloQuery(let value): try Datadog.SloQuery.coder.json(value)
                case .processTimeseriesQuery(let value): try Datadog.ProcessTimeseriesQuery.coder.json(value)
                case .containerTimeseriesQuery(let value): try Datadog.ContainerTimeseriesQuery.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
