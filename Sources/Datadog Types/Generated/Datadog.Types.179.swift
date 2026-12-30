public import Datadog_Types_1
public import JSON

extension Datadog {
    public enum SplitGraphSourceWidgetDefinition: Hashable, Sendable, JSON.Coded {
        indirect case barChartWidgetDefinition(Datadog.BarChartWidgetDefinition)
        indirect case changeWidgetDefinition(Datadog.ChangeWidgetDefinition)
        indirect case geomapWidgetDefinition(Datadog.GeomapWidgetDefinition)
        indirect case queryValueWidgetDefinition(Datadog.QueryValueWidgetDefinition)
        indirect case scatterPlotWidgetDefinition(Datadog.ScatterPlotWidgetDefinition)
        indirect case sunburstWidgetDefinition(Datadog.SunburstWidgetDefinition)
        indirect case tableWidgetDefinition(Datadog.TableWidgetDefinition)
        indirect case timeseriesWidgetDefinition(Datadog.TimeseriesWidgetDefinition)
        indirect case toplistWidgetDefinition(Datadog.ToplistWidgetDefinition)
        indirect case treeMapWidgetDefinition(Datadog.TreeMapWidgetDefinition)
        case other(JSON)
    }
}

extension Datadog.SplitGraphSourceWidgetDefinition {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["color_by"] == .string("user") && json["type"] == .string("treemap") {
                    return .treeMapWidgetDefinition(try Datadog.TreeMapWidgetDefinition.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("geomap") { return .geomapWidgetDefinition(try Datadog.GeomapWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bar_chart") { return .barChartWidgetDefinition(try Datadog.BarChartWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("change") { return .changeWidgetDefinition(try Datadog.ChangeWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("query_value") { return .queryValueWidgetDefinition(try Datadog.QueryValueWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("scatterplot") { return .scatterPlotWidgetDefinition(try Datadog.ScatterPlotWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sunburst") { return .sunburstWidgetDefinition(try Datadog.SunburstWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("query_table") { return .tableWidgetDefinition(try Datadog.TableWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("timeseries") { return .timeseriesWidgetDefinition(try Datadog.TimeseriesWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("toplist") { return .toplistWidgetDefinition(try Datadog.ToplistWidgetDefinition.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .barChartWidgetDefinition(let value): try Datadog.BarChartWidgetDefinition.coder.json(value)
                case .changeWidgetDefinition(let value): try Datadog.ChangeWidgetDefinition.coder.json(value)
                case .geomapWidgetDefinition(let value): try Datadog.GeomapWidgetDefinition.coder.json(value)
                case .queryValueWidgetDefinition(let value): try Datadog.QueryValueWidgetDefinition.coder.json(value)
                case .scatterPlotWidgetDefinition(let value): try Datadog.ScatterPlotWidgetDefinition.coder.json(value)
                case .sunburstWidgetDefinition(let value): try Datadog.SunburstWidgetDefinition.coder.json(value)
                case .tableWidgetDefinition(let value): try Datadog.TableWidgetDefinition.coder.json(value)
                case .timeseriesWidgetDefinition(let value): try Datadog.TimeseriesWidgetDefinition.coder.json(value)
                case .toplistWidgetDefinition(let value): try Datadog.ToplistWidgetDefinition.coder.json(value)
                case .treeMapWidgetDefinition(let value): try Datadog.TreeMapWidgetDefinition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
