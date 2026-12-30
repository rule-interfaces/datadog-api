public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_22
public import Datadog_Types_24
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeWidgetRequest: Hashable, Sendable, JSON.Coded {
        public var apmQuery: Datadog.LogQueryDefinition?
        public var changeType: Datadog.ChangeWidgetRequest.ChangeType?
        public var compareTo: Datadog.ChangeWidgetRequest.CompareTo?
        public var eventQuery: Datadog.LogQueryDefinition?
        public var formulas: [Datadog.WidgetFormula]?
        public var increaseGood: Bool?
        public var logQuery: Datadog.LogQueryDefinition?
        public var networkQuery: Datadog.LogQueryDefinition?
        public var orderBy: Datadog.ChangeWidgetRequest.OrderBy?
        public var orderDir: Datadog.ChangeWidgetRequest.OrderDir?
        public var processQuery: Datadog.ProcessQueryDefinition?
        public var profileMetricsQuery: Datadog.LogQueryDefinition?
        public var q: String?
        public var queries: [Datadog.FormulaAndFunctionQueryDefinition]?
        public var responseFormat: Datadog.ChangeWidgetRequest.ResponseFormat?
        public var rumQuery: Datadog.LogQueryDefinition?
        public var securityQuery: Datadog.LogQueryDefinition?
        public var showPresent: Bool?

        @inline(never)
        public init(
            apmQuery: Datadog.LogQueryDefinition? = nil,
            changeType: Datadog.ChangeWidgetRequest.ChangeType? = nil,
            compareTo: Datadog.ChangeWidgetRequest.CompareTo? = nil,
            eventQuery: Datadog.LogQueryDefinition? = nil,
            formulas: [Datadog.WidgetFormula]? = nil,
            increaseGood: Bool? = nil,
            logQuery: Datadog.LogQueryDefinition? = nil,
            networkQuery: Datadog.LogQueryDefinition? = nil,
            orderBy: Datadog.ChangeWidgetRequest.OrderBy? = nil,
            orderDir: Datadog.ChangeWidgetRequest.OrderDir? = nil,
            processQuery: Datadog.ProcessQueryDefinition? = nil,
            profileMetricsQuery: Datadog.LogQueryDefinition? = nil,
            q: String? = nil,
            queries: [Datadog.FormulaAndFunctionQueryDefinition]? = nil,
            responseFormat: Datadog.ChangeWidgetRequest.ResponseFormat? = nil,
            rumQuery: Datadog.LogQueryDefinition? = nil,
            securityQuery: Datadog.LogQueryDefinition? = nil,
            showPresent: Bool? = nil
        ) {
            self.apmQuery = apmQuery
            self.changeType = changeType
            self.compareTo = compareTo
            self.eventQuery = eventQuery
            self.formulas = formulas
            self.increaseGood = increaseGood
            self.logQuery = logQuery
            self.networkQuery = networkQuery
            self.orderBy = orderBy
            self.orderDir = orderDir
            self.processQuery = processQuery
            self.profileMetricsQuery = profileMetricsQuery
            self.q = q
            self.queries = queries
            self.responseFormat = responseFormat
            self.rumQuery = rumQuery
            self.securityQuery = securityQuery
            self.showPresent = showPresent
        }
    }
}

extension Datadog.ChangeWidgetRequest.ChangeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "absolute": .absolute
            case "relative": .relative
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .absolute: "absolute"
        case .relative: "relative"
        case .other(let value): value
        }
    }
}

extension Datadog.ChangeWidgetRequest.CompareTo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hour_before": .hourBefore
            case "day_before": .dayBefore
            case "week_before": .weekBefore
            case "month_before": .monthBefore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hourBefore: "hour_before"
        case .dayBefore: "day_before"
        case .weekBefore: "week_before"
        case .monthBefore: "month_before"
        case .other(let value): value
        }
    }
}

extension Datadog.ChangeWidgetRequest.OrderBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "change": .change
            case "name": .name
            case "present": .present
            case "past": .past
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .change: "change"
        case .name: "name"
        case .present: "present"
        case .past: "past"
        case .other(let value): value
        }
    }
}

extension Datadog.ChangeWidgetRequest.OrderDir {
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

extension Datadog.ChangeWidgetRequest.ResponseFormat {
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

extension Datadog.ChangeWidgetRequest {
    public enum ChangeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case absolute
        case relative
        case other(String)
    }
}

extension Datadog.ChangeWidgetRequest {
    public enum CompareTo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hourBefore
        case dayBefore
        case weekBefore
        case monthBefore
        case other(String)
    }
}

extension Datadog.ChangeWidgetRequest {
    public enum OrderBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case change
        case name
        case present
        case past
        case other(String)
    }
}

extension Datadog.ChangeWidgetRequest {
    public enum OrderDir: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Datadog.ChangeWidgetRequest {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeseries
        case scalar
        case eventList
        case other(String)
    }
}
