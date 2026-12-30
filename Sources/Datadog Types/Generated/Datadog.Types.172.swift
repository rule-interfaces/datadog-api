public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_22
public import Datadog_Types_23
public import Datadog_Types_24
public import Datadog_Types_6
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributionWidgetRequest: Hashable, Sendable, JSON.Coded {
        public var apmQuery: Datadog.LogQueryDefinition?
        public var apmStatsQuery: Datadog.ApmStatsQueryDefinition?
        public var eventQuery: Datadog.LogQueryDefinition?
        public var formulas: [Datadog.WidgetFormula]?
        public var logQuery: Datadog.LogQueryDefinition?
        public var networkQuery: Datadog.LogQueryDefinition?
        public var processQuery: Datadog.ProcessQueryDefinition?
        public var profileMetricsQuery: Datadog.LogQueryDefinition?
        public var q: String?
        public var queries: [Datadog.FormulaAndFunctionQueryDefinition]?
        public var query: Datadog.DistributionWidgetHistogramRequestQuery?
        public var requestType: String?
        public var responseFormat: Datadog.DistributionWidgetRequest.ResponseFormat?
        public var rumQuery: Datadog.LogQueryDefinition?
        public var securityQuery: Datadog.LogQueryDefinition?
        public var style: Datadog.WidgetStyle?

        @inline(never)
        public init(
            apmQuery: Datadog.LogQueryDefinition? = nil,
            apmStatsQuery: Datadog.ApmStatsQueryDefinition? = nil,
            eventQuery: Datadog.LogQueryDefinition? = nil,
            formulas: [Datadog.WidgetFormula]? = nil,
            logQuery: Datadog.LogQueryDefinition? = nil,
            networkQuery: Datadog.LogQueryDefinition? = nil,
            processQuery: Datadog.ProcessQueryDefinition? = nil,
            profileMetricsQuery: Datadog.LogQueryDefinition? = nil,
            q: String? = nil,
            queries: [Datadog.FormulaAndFunctionQueryDefinition]? = nil,
            query: Datadog.DistributionWidgetHistogramRequestQuery? = nil,
            requestType: String? = nil,
            responseFormat: Datadog.DistributionWidgetRequest.ResponseFormat? = nil,
            rumQuery: Datadog.LogQueryDefinition? = nil,
            securityQuery: Datadog.LogQueryDefinition? = nil,
            style: Datadog.WidgetStyle? = nil
        ) {
            self.apmQuery = apmQuery
            self.apmStatsQuery = apmStatsQuery
            self.eventQuery = eventQuery
            self.formulas = formulas
            self.logQuery = logQuery
            self.networkQuery = networkQuery
            self.processQuery = processQuery
            self.profileMetricsQuery = profileMetricsQuery
            self.q = q
            self.queries = queries
            self.query = query
            self.requestType = requestType
            self.responseFormat = responseFormat
            self.rumQuery = rumQuery
            self.securityQuery = securityQuery
            self.style = style
        }
    }
}

extension Datadog.DistributionWidgetRequest.ResponseFormat {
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

extension Datadog.DistributionWidgetRequest {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeseries
        case scalar
        case eventList
        case other(String)
    }
}
