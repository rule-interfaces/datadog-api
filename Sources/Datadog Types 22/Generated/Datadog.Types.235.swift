public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import Datadog_Types_5
public import Datadog_Types_6
public import Datadog_Types_7
public import JSON

extension Datadog {
    public enum ScalarQuery: Hashable, Sendable, JSON.Coded {
        indirect case metricsScalarQuery(Datadog.MetricsScalarQuery)
        indirect case eventsScalarQuery(Datadog.EventsScalarQuery)
        indirect case apmResourceStatsQuery(Datadog.ApmResourceStatsQuery)
        indirect case apmMetricsQuery(Datadog.ApmMetricsQuery)
        indirect case apmDependencyStatsQuery(Datadog.ApmDependencyStatsQuery)
        indirect case sloQuery(Datadog.SloQuery)
        indirect case processScalarQuery(Datadog.ProcessScalarQuery)
        indirect case containerScalarQuery(Datadog.ContainerScalarQuery)
        case other(JSON)
    }
}

extension Datadog.ScalarQuery {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["data_source"] == .string("apm_dependency_stats") { return .apmDependencyStatsQuery(try Datadog.ApmDependencyStatsQuery.coder.parse(json: json)) }
                if json.isObject && json["data_source"] == .string("apm_resource_stats") { return .apmResourceStatsQuery(try Datadog.ApmResourceStatsQuery.coder.parse(json: json)) }
                if json.isObject && json["data_source"] == .string("apm_metrics") { return .apmMetricsQuery(try Datadog.ApmMetricsQuery.coder.parse(json: json)) }
                if json.isObject && json["data_source"] == .string("slo") { return .sloQuery(try Datadog.SloQuery.coder.parse(json: json)) }
                if json.isObject && json["data_source"] == .string("process") { return .processScalarQuery(try Datadog.ProcessScalarQuery.coder.parse(json: json)) }
                if json.isObject && json["data_source"] == .string("container") { return .containerScalarQuery(try Datadog.ContainerScalarQuery.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["data_source", "query", "aggregator"]) { return .metricsScalarQuery(try Datadog.MetricsScalarQuery.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["data_source", "compute"]) { return .eventsScalarQuery(try Datadog.EventsScalarQuery.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metricsScalarQuery(let value): try Datadog.MetricsScalarQuery.coder.json(value)
                case .eventsScalarQuery(let value): try Datadog.EventsScalarQuery.coder.json(value)
                case .apmResourceStatsQuery(let value): try Datadog.ApmResourceStatsQuery.coder.json(value)
                case .apmMetricsQuery(let value): try Datadog.ApmMetricsQuery.coder.json(value)
                case .apmDependencyStatsQuery(let value): try Datadog.ApmDependencyStatsQuery.coder.json(value)
                case .sloQuery(let value): try Datadog.SloQuery.coder.json(value)
                case .processScalarQuery(let value): try Datadog.ProcessScalarQuery.coder.json(value)
                case .containerScalarQuery(let value): try Datadog.ContainerScalarQuery.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
