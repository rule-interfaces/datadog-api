public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_19
public import Datadog_Types_20
public import Datadog_Types_22
public import Datadog_Types_24
public import Datadog_Types_6
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableWidgetRequest: Hashable, Sendable, JSON.Coded {
        public var aggregator: Datadog.TableWidgetRequest.Aggregator?
        public var alias: String?
        public var apmQuery: Datadog.LogQueryDefinition?
        public var apmStatsQuery: Datadog.ApmStatsQueryDefinition?
        public var cellDisplayMode: [Datadog.TableWidgetRequest.CellDisplayMode]?
        public var conditionalFormats: [Datadog.WidgetConditionalFormat]?
        public var eventQuery: Datadog.LogQueryDefinition?
        public var formulas: [Datadog.WidgetFormula]?
        public var limit: Int64?
        public var logQuery: Datadog.LogQueryDefinition?
        public var networkQuery: Datadog.LogQueryDefinition?
        public var order: Datadog.TableWidgetRequest.Order?
        public var processQuery: Datadog.ProcessQueryDefinition?
        public var profileMetricsQuery: Datadog.LogQueryDefinition?
        public var q: String?
        public var queries: [Datadog.FormulaAndFunctionQueryDefinition]?
        public var responseFormat: Datadog.TableWidgetRequest.ResponseFormat?
        public var rumQuery: Datadog.LogQueryDefinition?
        public var securityQuery: Datadog.LogQueryDefinition?
        public var sort: Datadog.WidgetSortBy?
        public var textFormats: [[Datadog.TableWidgetTextFormatRule]]?

        @inline(never)
        public init(
            aggregator: Datadog.TableWidgetRequest.Aggregator? = nil,
            alias: String? = nil,
            apmQuery: Datadog.LogQueryDefinition? = nil,
            apmStatsQuery: Datadog.ApmStatsQueryDefinition? = nil,
            cellDisplayMode: [Datadog.TableWidgetRequest.CellDisplayMode]? = nil,
            conditionalFormats: [Datadog.WidgetConditionalFormat]? = nil,
            eventQuery: Datadog.LogQueryDefinition? = nil,
            formulas: [Datadog.WidgetFormula]? = nil,
            limit: Int64? = nil,
            logQuery: Datadog.LogQueryDefinition? = nil,
            networkQuery: Datadog.LogQueryDefinition? = nil,
            order: Datadog.TableWidgetRequest.Order? = nil,
            processQuery: Datadog.ProcessQueryDefinition? = nil,
            profileMetricsQuery: Datadog.LogQueryDefinition? = nil,
            q: String? = nil,
            queries: [Datadog.FormulaAndFunctionQueryDefinition]? = nil,
            responseFormat: Datadog.TableWidgetRequest.ResponseFormat? = nil,
            rumQuery: Datadog.LogQueryDefinition? = nil,
            securityQuery: Datadog.LogQueryDefinition? = nil,
            sort: Datadog.WidgetSortBy? = nil,
            textFormats: [[Datadog.TableWidgetTextFormatRule]]? = nil
        ) {
            self.aggregator = aggregator
            self.alias = alias
            self.apmQuery = apmQuery
            self.apmStatsQuery = apmStatsQuery
            self.cellDisplayMode = cellDisplayMode
            self.conditionalFormats = conditionalFormats
            self.eventQuery = eventQuery
            self.formulas = formulas
            self.limit = limit
            self.logQuery = logQuery
            self.networkQuery = networkQuery
            self.order = order
            self.processQuery = processQuery
            self.profileMetricsQuery = profileMetricsQuery
            self.q = q
            self.queries = queries
            self.responseFormat = responseFormat
            self.rumQuery = rumQuery
            self.securityQuery = securityQuery
            self.sort = sort
            self.textFormats = textFormats
        }
    }
}

extension Datadog.TableWidgetRequest.Aggregator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "avg": .avg
            case "last": .last
            case "max": .max
            case "min": .min
            case "sum": .sum
            case "percentile": .percentile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .avg: "avg"
        case .last: "last"
        case .max: "max"
        case .min: "min"
        case .sum: "sum"
        case .percentile: "percentile"
        case .other(let value): value
        }
    }
}

extension Datadog.TableWidgetRequest.CellDisplayMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "number": .number
            case "bar": .bar
            case "trend": .trend
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .number: "number"
        case .bar: "bar"
        case .trend: "trend"
        case .other(let value): value
        }
    }
}

extension Datadog.TableWidgetRequest.Order {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Datadog.TableWidgetRequest.ResponseFormat {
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

extension Datadog.TableWidgetRequest {
    public enum Aggregator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avg
        case last
        case max
        case min
        case sum
        case percentile
        case other(String)
    }
}

extension Datadog.TableWidgetRequest {
    public enum CellDisplayMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case number
        case bar
        case trend
        case other(String)
    }
}

extension Datadog.TableWidgetRequest {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Datadog.TableWidgetRequest {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeseries
        case scalar
        case eventList
        case other(String)
    }
}
