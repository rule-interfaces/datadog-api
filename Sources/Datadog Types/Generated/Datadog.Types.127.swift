public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_16
public import Datadog_Types_17
public import Datadog_Types_18
public import Datadog_Types_19
public import Datadog_Types_20
public import Datadog_Types_21
public import Datadog_Types_22
public import Datadog_Types_24
public import Datadog_Types_3
public import Datadog_Types_4
public import Datadog_Types_5
public import Datadog_Types_6
public import JSON

extension Datadog {
    public enum V1WidgetDefinition: Hashable, Sendable, JSON.Coded {
        indirect case alertGraphWidgetDefinition(Datadog.AlertGraphWidgetDefinition)
        indirect case alertValueWidgetDefinition(Datadog.AlertValueWidgetDefinition)
        indirect case barChartWidgetDefinition(Datadog.BarChartWidgetDefinition)
        indirect case changeWidgetDefinition(Datadog.ChangeWidgetDefinition)
        indirect case checkStatusWidgetDefinition(Datadog.CheckStatusWidgetDefinition)
        indirect case cohortWidgetDefinition(Datadog.CohortWidgetDefinition)
        indirect case distributionWidgetDefinition(Datadog.DistributionWidgetDefinition)
        indirect case embeddedAppWidgetDefinition(Datadog.EmbeddedAppWidgetDefinition)
        indirect case eventStreamWidgetDefinition(Datadog.EventStreamWidgetDefinition)
        indirect case eventTimelineWidgetDefinition(Datadog.EventTimelineWidgetDefinition)
        indirect case freeTextWidgetDefinition(Datadog.FreeTextWidgetDefinition)
        indirect case funnelWidgetDefinition(Datadog.FunnelWidgetDefinition)
        indirect case productAnalyticsFunnelWidgetDefinition(Datadog.ProductAnalyticsFunnelWidgetDefinition)
        indirect case geomapWidgetDefinition(Datadog.GeomapWidgetDefinition)
        indirect case groupWidgetDefinition(Datadog.GroupWidgetDefinition)
        indirect case heatgridWidgetDefinition(Datadog.HeatgridWidgetDefinition)
        indirect case heatMapWidgetDefinition(Datadog.HeatMapWidgetDefinition)
        indirect case hostMapWidgetDefinition(Datadog.HostMapWidgetDefinition)
        indirect case iFrameWidgetDefinition(Datadog.IFrameWidgetDefinition)
        indirect case imageWidgetDefinition(Datadog.ImageWidgetDefinition)
        indirect case journeyMapWidgetDefinition(Datadog.JourneyMapWidgetDefinition)
        indirect case listStreamWidgetDefinition(Datadog.ListStreamWidgetDefinition)
        indirect case logStreamWidgetDefinition(Datadog.LogStreamWidgetDefinition)
        indirect case monitorSummaryWidgetDefinition(Datadog.MonitorSummaryWidgetDefinition)
        indirect case noteWidgetDefinition(Datadog.NoteWidgetDefinition)
        indirect case powerpackWidgetDefinition(Datadog.PowerpackWidgetDefinition)
        indirect case pointPlotWidgetDefinition(Datadog.PointPlotWidgetDefinition)
        indirect case queryValueWidgetDefinition(Datadog.QueryValueWidgetDefinition)
        indirect case retentionCurveWidgetDefinition(Datadog.RetentionCurveWidgetDefinition)
        indirect case runWorkflowWidgetDefinition(Datadog.RunWorkflowWidgetDefinition)
        indirect case sloListWidgetDefinition(Datadog.SLOListWidgetDefinition)
        indirect case sloWidgetDefinition(Datadog.SLOWidgetDefinition)
        indirect case scatterPlotWidgetDefinition(Datadog.ScatterPlotWidgetDefinition)
        indirect case sankeyWidgetDefinition(Datadog.SankeyWidgetDefinition)
        indirect case serviceMapWidgetDefinition(Datadog.ServiceMapWidgetDefinition)
        indirect case serviceSummaryWidgetDefinition(Datadog.ServiceSummaryWidgetDefinition)
        indirect case splitGraphWidgetDefinition(Datadog.SplitGraphWidgetDefinition)
        indirect case sunburstWidgetDefinition(Datadog.SunburstWidgetDefinition)
        indirect case tableWidgetDefinition(Datadog.TableWidgetDefinition)
        indirect case timeseriesWidgetDefinition(Datadog.TimeseriesWidgetDefinition)
        indirect case toplistWidgetDefinition(Datadog.ToplistWidgetDefinition)
        indirect case topologyMapWidgetDefinition(Datadog.TopologyMapWidgetDefinition)
        indirect case treeMapWidgetDefinition(Datadog.TreeMapWidgetDefinition)
        indirect case wildcardWidgetDefinition(Datadog.WildcardWidgetDefinition)
        case other(JSON)
    }
}

extension Datadog.V1WidgetDefinition {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["layout_type"] == .string("ordered") && json["type"] == .string("group") {
                    return .groupWidgetDefinition(try Datadog.GroupWidgetDefinition.coder.parse(json: json))
                }
                if json.isObject && json["color_by"] == .string("user") && json["type"] == .string("treemap") {
                    return .treeMapWidgetDefinition(try Datadog.TreeMapWidgetDefinition.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("geomap") { return .geomapWidgetDefinition(try Datadog.GeomapWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("trace_service") { return .serviceSummaryWidgetDefinition(try Datadog.ServiceSummaryWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("split_group") { return .splitGraphWidgetDefinition(try Datadog.SplitGraphWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("alert_graph") { return .alertGraphWidgetDefinition(try Datadog.AlertGraphWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("check_status") { return .checkStatusWidgetDefinition(try Datadog.CheckStatusWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("heatgrid") { return .heatgridWidgetDefinition(try Datadog.HeatgridWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("servicemap") { return .serviceMapWidgetDefinition(try Datadog.ServiceMapWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("wildcard") { return .wildcardWidgetDefinition(try Datadog.WildcardWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("alert_value") { return .alertValueWidgetDefinition(try Datadog.AlertValueWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bar_chart") { return .barChartWidgetDefinition(try Datadog.BarChartWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("change") { return .changeWidgetDefinition(try Datadog.ChangeWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cohort") { return .cohortWidgetDefinition(try Datadog.CohortWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("distribution") { return .distributionWidgetDefinition(try Datadog.DistributionWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("event_stream") { return .eventStreamWidgetDefinition(try Datadog.EventStreamWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("event_timeline") { return .eventTimelineWidgetDefinition(try Datadog.EventTimelineWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("free_text") { return .freeTextWidgetDefinition(try Datadog.FreeTextWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("funnel") {
                    do throws(JSON.Error) {
                        return .funnelWidgetDefinition(try Datadog.FunnelWidgetDefinition.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("funnel") { return .productAnalyticsFunnelWidgetDefinition(try Datadog.ProductAnalyticsFunnelWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("heatmap") { return .heatMapWidgetDefinition(try Datadog.HeatMapWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("hostmap") { return .hostMapWidgetDefinition(try Datadog.HostMapWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("iframe") { return .iFrameWidgetDefinition(try Datadog.IFrameWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image") { return .imageWidgetDefinition(try Datadog.ImageWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("journey_map") { return .journeyMapWidgetDefinition(try Datadog.JourneyMapWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("list_stream") { return .listStreamWidgetDefinition(try Datadog.ListStreamWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("manage_status") { return .monitorSummaryWidgetDefinition(try Datadog.MonitorSummaryWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("note") { return .noteWidgetDefinition(try Datadog.NoteWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("powerpack") { return .powerpackWidgetDefinition(try Datadog.PowerpackWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("point_plot") { return .pointPlotWidgetDefinition(try Datadog.PointPlotWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("query_value") { return .queryValueWidgetDefinition(try Datadog.QueryValueWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("retention_curve") { return .retentionCurveWidgetDefinition(try Datadog.RetentionCurveWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("run_workflow") { return .runWorkflowWidgetDefinition(try Datadog.RunWorkflowWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("slo_list") { return .sloListWidgetDefinition(try Datadog.SLOListWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("slo") { return .sloWidgetDefinition(try Datadog.SLOWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("scatterplot") { return .scatterPlotWidgetDefinition(try Datadog.ScatterPlotWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sankey") { return .sankeyWidgetDefinition(try Datadog.SankeyWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sunburst") { return .sunburstWidgetDefinition(try Datadog.SunburstWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("query_table") { return .tableWidgetDefinition(try Datadog.TableWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("timeseries") { return .timeseriesWidgetDefinition(try Datadog.TimeseriesWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("toplist") { return .toplistWidgetDefinition(try Datadog.ToplistWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("embedded_app") { return .embeddedAppWidgetDefinition(try Datadog.EmbeddedAppWidgetDefinition.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("log_stream") { return .logStreamWidgetDefinition(try Datadog.LogStreamWidgetDefinition.coder.parse(json: json)) }
                if json.isObject { return .topologyMapWidgetDefinition(try Datadog.TopologyMapWidgetDefinition.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .alertGraphWidgetDefinition(let value): try Datadog.AlertGraphWidgetDefinition.coder.json(value)
                case .alertValueWidgetDefinition(let value): try Datadog.AlertValueWidgetDefinition.coder.json(value)
                case .barChartWidgetDefinition(let value): try Datadog.BarChartWidgetDefinition.coder.json(value)
                case .changeWidgetDefinition(let value): try Datadog.ChangeWidgetDefinition.coder.json(value)
                case .checkStatusWidgetDefinition(let value): try Datadog.CheckStatusWidgetDefinition.coder.json(value)
                case .cohortWidgetDefinition(let value): try Datadog.CohortWidgetDefinition.coder.json(value)
                case .distributionWidgetDefinition(let value): try Datadog.DistributionWidgetDefinition.coder.json(value)
                case .embeddedAppWidgetDefinition(let value): try Datadog.EmbeddedAppWidgetDefinition.coder.json(value)
                case .eventStreamWidgetDefinition(let value): try Datadog.EventStreamWidgetDefinition.coder.json(value)
                case .eventTimelineWidgetDefinition(let value): try Datadog.EventTimelineWidgetDefinition.coder.json(value)
                case .freeTextWidgetDefinition(let value): try Datadog.FreeTextWidgetDefinition.coder.json(value)
                case .funnelWidgetDefinition(let value): try Datadog.FunnelWidgetDefinition.coder.json(value)
                case .productAnalyticsFunnelWidgetDefinition(let value): try Datadog.ProductAnalyticsFunnelWidgetDefinition.coder.json(value)
                case .geomapWidgetDefinition(let value): try Datadog.GeomapWidgetDefinition.coder.json(value)
                case .groupWidgetDefinition(let value): try Datadog.GroupWidgetDefinition.coder.json(value)
                case .heatgridWidgetDefinition(let value): try Datadog.HeatgridWidgetDefinition.coder.json(value)
                case .heatMapWidgetDefinition(let value): try Datadog.HeatMapWidgetDefinition.coder.json(value)
                case .hostMapWidgetDefinition(let value): try Datadog.HostMapWidgetDefinition.coder.json(value)
                case .iFrameWidgetDefinition(let value): try Datadog.IFrameWidgetDefinition.coder.json(value)
                case .imageWidgetDefinition(let value): try Datadog.ImageWidgetDefinition.coder.json(value)
                case .journeyMapWidgetDefinition(let value): try Datadog.JourneyMapWidgetDefinition.coder.json(value)
                case .listStreamWidgetDefinition(let value): try Datadog.ListStreamWidgetDefinition.coder.json(value)
                case .logStreamWidgetDefinition(let value): try Datadog.LogStreamWidgetDefinition.coder.json(value)
                case .monitorSummaryWidgetDefinition(let value): try Datadog.MonitorSummaryWidgetDefinition.coder.json(value)
                case .noteWidgetDefinition(let value): try Datadog.NoteWidgetDefinition.coder.json(value)
                case .powerpackWidgetDefinition(let value): try Datadog.PowerpackWidgetDefinition.coder.json(value)
                case .pointPlotWidgetDefinition(let value): try Datadog.PointPlotWidgetDefinition.coder.json(value)
                case .queryValueWidgetDefinition(let value): try Datadog.QueryValueWidgetDefinition.coder.json(value)
                case .retentionCurveWidgetDefinition(let value): try Datadog.RetentionCurveWidgetDefinition.coder.json(value)
                case .runWorkflowWidgetDefinition(let value): try Datadog.RunWorkflowWidgetDefinition.coder.json(value)
                case .sloListWidgetDefinition(let value): try Datadog.SLOListWidgetDefinition.coder.json(value)
                case .sloWidgetDefinition(let value): try Datadog.SLOWidgetDefinition.coder.json(value)
                case .scatterPlotWidgetDefinition(let value): try Datadog.ScatterPlotWidgetDefinition.coder.json(value)
                case .sankeyWidgetDefinition(let value): try Datadog.SankeyWidgetDefinition.coder.json(value)
                case .serviceMapWidgetDefinition(let value): try Datadog.ServiceMapWidgetDefinition.coder.json(value)
                case .serviceSummaryWidgetDefinition(let value): try Datadog.ServiceSummaryWidgetDefinition.coder.json(value)
                case .splitGraphWidgetDefinition(let value): try Datadog.SplitGraphWidgetDefinition.coder.json(value)
                case .sunburstWidgetDefinition(let value): try Datadog.SunburstWidgetDefinition.coder.json(value)
                case .tableWidgetDefinition(let value): try Datadog.TableWidgetDefinition.coder.json(value)
                case .timeseriesWidgetDefinition(let value): try Datadog.TimeseriesWidgetDefinition.coder.json(value)
                case .toplistWidgetDefinition(let value): try Datadog.ToplistWidgetDefinition.coder.json(value)
                case .topologyMapWidgetDefinition(let value): try Datadog.TopologyMapWidgetDefinition.coder.json(value)
                case .treeMapWidgetDefinition(let value): try Datadog.TreeMapWidgetDefinition.coder.json(value)
                case .wildcardWidgetDefinition(let value): try Datadog.WildcardWidgetDefinition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
