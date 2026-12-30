public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_22
public import Datadog_Types_24
public import Datadog_Types_6
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesWidgetRequest: Hashable, Sendable, JSON.Coded {
        public var apmQuery: Datadog.LogQueryDefinition?
        public var auditQuery: Datadog.LogQueryDefinition?
        public var displayType: Datadog.TimeseriesWidgetRequest.DisplayType?
        public var eventQuery: Datadog.LogQueryDefinition?
        public var formulas: [Datadog.WidgetFormula]?
        public var logQuery: Datadog.LogQueryDefinition?
        public var metadata: [Datadog.TimeseriesWidgetExpressionAlias]?
        public var networkQuery: Datadog.LogQueryDefinition?
        public var onRightYaxis: Bool?
        public var processQuery: Datadog.ProcessQueryDefinition?
        public var profileMetricsQuery: Datadog.LogQueryDefinition?
        public var q: String?
        public var queries: [Datadog.FormulaAndFunctionQueryDefinition]?
        public var responseFormat: Datadog.TimeseriesWidgetRequest.ResponseFormat?
        public var rumQuery: Datadog.LogQueryDefinition?
        public var securityQuery: Datadog.LogQueryDefinition?
        public var style: Datadog.TimeseriesRequestStyle?

        @inline(never)
        public init(
            apmQuery: Datadog.LogQueryDefinition? = nil,
            auditQuery: Datadog.LogQueryDefinition? = nil,
            displayType: Datadog.TimeseriesWidgetRequest.DisplayType? = nil,
            eventQuery: Datadog.LogQueryDefinition? = nil,
            formulas: [Datadog.WidgetFormula]? = nil,
            logQuery: Datadog.LogQueryDefinition? = nil,
            metadata: [Datadog.TimeseriesWidgetExpressionAlias]? = nil,
            networkQuery: Datadog.LogQueryDefinition? = nil,
            onRightYaxis: Bool? = nil,
            processQuery: Datadog.ProcessQueryDefinition? = nil,
            profileMetricsQuery: Datadog.LogQueryDefinition? = nil,
            q: String? = nil,
            queries: [Datadog.FormulaAndFunctionQueryDefinition]? = nil,
            responseFormat: Datadog.TimeseriesWidgetRequest.ResponseFormat? = nil,
            rumQuery: Datadog.LogQueryDefinition? = nil,
            securityQuery: Datadog.LogQueryDefinition? = nil,
            style: Datadog.TimeseriesRequestStyle? = nil
        ) {
            self.apmQuery = apmQuery
            self.auditQuery = auditQuery
            self.displayType = displayType
            self.eventQuery = eventQuery
            self.formulas = formulas
            self.logQuery = logQuery
            self.metadata = metadata
            self.networkQuery = networkQuery
            self.onRightYaxis = onRightYaxis
            self.processQuery = processQuery
            self.profileMetricsQuery = profileMetricsQuery
            self.q = q
            self.queries = queries
            self.responseFormat = responseFormat
            self.rumQuery = rumQuery
            self.securityQuery = securityQuery
            self.style = style
        }
    }
}

extension Datadog.TimeseriesWidgetRequest.DisplayType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "area": .area
            case "bars": .bars
            case "line": .line
            case "overlay": .overlay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .area: "area"
        case .bars: "bars"
        case .line: "line"
        case .overlay: "overlay"
        case .other(let value): value
        }
    }
}

extension Datadog.TimeseriesWidgetRequest.ResponseFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "timeseries": .timeseries
            case "scalar": .scalar
            case "event_list": .eventList
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .timeseries: "timeseries"
        case .scalar: "scalar"
        case .eventList: "event_list"
        case .other(let value): value
        }
    }
}

extension Datadog.TimeseriesWidgetRequest {
    public enum DisplayType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case area
        case bars
        case line
        case overlay
        case other(String)
    }
}

extension Datadog.TimeseriesWidgetRequest {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeseries
        case scalar
        case eventList
        case other(String)
    }
}
