public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_18
public import Datadog_Types_22
public import Datadog_Types_24
public import Datadog_Types_6
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryValueWidgetRequest: Hashable, Sendable, JSON.Coded {
        public var aggregator: Datadog.QueryValueWidgetRequest.Aggregator?
        public var apmQuery: Datadog.LogQueryDefinition?
        public var auditQuery: Datadog.LogQueryDefinition?
        public var comparison: Datadog.QueryValueWidgetComparison?
        public var conditionalFormats: [Datadog.WidgetConditionalFormat]?
        public var eventQuery: Datadog.LogQueryDefinition?
        public var formulas: [Datadog.WidgetFormula]?
        public var logQuery: Datadog.LogQueryDefinition?
        public var networkQuery: Datadog.LogQueryDefinition?
        public var processQuery: Datadog.ProcessQueryDefinition?
        public var profileMetricsQuery: Datadog.LogQueryDefinition?
        public var q: String?
        public var queries: [Datadog.FormulaAndFunctionQueryDefinition]?
        public var responseFormat: Datadog.QueryValueWidgetRequest.ResponseFormat?
        public var rumQuery: Datadog.LogQueryDefinition?
        public var securityQuery: Datadog.LogQueryDefinition?

        @inline(never)
        public init(
            aggregator: Datadog.QueryValueWidgetRequest.Aggregator? = nil,
            apmQuery: Datadog.LogQueryDefinition? = nil,
            auditQuery: Datadog.LogQueryDefinition? = nil,
            comparison: Datadog.QueryValueWidgetComparison? = nil,
            conditionalFormats: [Datadog.WidgetConditionalFormat]? = nil,
            eventQuery: Datadog.LogQueryDefinition? = nil,
            formulas: [Datadog.WidgetFormula]? = nil,
            logQuery: Datadog.LogQueryDefinition? = nil,
            networkQuery: Datadog.LogQueryDefinition? = nil,
            processQuery: Datadog.ProcessQueryDefinition? = nil,
            profileMetricsQuery: Datadog.LogQueryDefinition? = nil,
            q: String? = nil,
            queries: [Datadog.FormulaAndFunctionQueryDefinition]? = nil,
            responseFormat: Datadog.QueryValueWidgetRequest.ResponseFormat? = nil,
            rumQuery: Datadog.LogQueryDefinition? = nil,
            securityQuery: Datadog.LogQueryDefinition? = nil
        ) {
            self.aggregator = aggregator
            self.apmQuery = apmQuery
            self.auditQuery = auditQuery
            self.comparison = comparison
            self.conditionalFormats = conditionalFormats
            self.eventQuery = eventQuery
            self.formulas = formulas
            self.logQuery = logQuery
            self.networkQuery = networkQuery
            self.processQuery = processQuery
            self.profileMetricsQuery = profileMetricsQuery
            self.q = q
            self.queries = queries
            self.responseFormat = responseFormat
            self.rumQuery = rumQuery
            self.securityQuery = securityQuery
        }
    }
}

extension Datadog.QueryValueWidgetRequest.Aggregator {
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

extension Datadog.QueryValueWidgetRequest.ResponseFormat {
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

extension Datadog.QueryValueWidgetRequest {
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

extension Datadog.QueryValueWidgetRequest {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeseries
        case scalar
        case eventList
        case other(String)
    }
}
