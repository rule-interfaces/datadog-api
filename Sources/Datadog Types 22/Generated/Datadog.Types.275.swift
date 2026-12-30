public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScatterPlotRequest: Hashable, Sendable, JSON.Coded {
        public var aggregator: Datadog.ScatterPlotRequest.Aggregator?
        public var apmQuery: Datadog.LogQueryDefinition?
        public var eventQuery: Datadog.LogQueryDefinition?
        public var logQuery: Datadog.LogQueryDefinition?
        public var networkQuery: Datadog.LogQueryDefinition?
        public var processQuery: Datadog.ProcessQueryDefinition?
        public var profileMetricsQuery: Datadog.LogQueryDefinition?
        public var q: String?
        public var rumQuery: Datadog.LogQueryDefinition?
        public var securityQuery: Datadog.LogQueryDefinition?

        @inline(never)
        public init(
            aggregator: Datadog.ScatterPlotRequest.Aggregator? = nil,
            apmQuery: Datadog.LogQueryDefinition? = nil,
            eventQuery: Datadog.LogQueryDefinition? = nil,
            logQuery: Datadog.LogQueryDefinition? = nil,
            networkQuery: Datadog.LogQueryDefinition? = nil,
            processQuery: Datadog.ProcessQueryDefinition? = nil,
            profileMetricsQuery: Datadog.LogQueryDefinition? = nil,
            q: String? = nil,
            rumQuery: Datadog.LogQueryDefinition? = nil,
            securityQuery: Datadog.LogQueryDefinition? = nil
        ) {
            self.aggregator = aggregator
            self.apmQuery = apmQuery
            self.eventQuery = eventQuery
            self.logQuery = logQuery
            self.networkQuery = networkQuery
            self.processQuery = processQuery
            self.profileMetricsQuery = profileMetricsQuery
            self.q = q
            self.rumQuery = rumQuery
            self.securityQuery = securityQuery
        }
    }
}

extension Datadog.ScatterPlotRequest.Aggregator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "avg": .avg
            case "last": .last
            case "max": .max
            case "min": .min
            case "sum": .sum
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
        case .other(let value): value
        }
    }
}

extension Datadog.ScatterPlotRequest {
    public enum Aggregator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avg
        case last
        case max
        case min
        case sum
        case other(String)
    }
}
