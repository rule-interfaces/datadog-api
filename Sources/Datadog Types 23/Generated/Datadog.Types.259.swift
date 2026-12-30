public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_22
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOHistoryResponseData: Hashable, Sendable, JSON.Coded {
        public var fromTs: Int64?
        public var groupBy: [String]?
        public var groups: [Datadog.SLOHistoryMonitor]?
        public var monitors: [Datadog.SLOHistoryMonitor]?
        public var overall: Datadog.SLOHistorySLIData?
        public var series: Datadog.SLOHistoryMetrics?
        public var thresholds: [String: Datadog.SLOThreshold]?
        public var toTs: Int64?
        public var type: Datadog.SLOHistoryResponseData.TypeValue?
        public var typeId: Int32?

        public init(
            fromTs: Int64? = nil,
            groupBy: [String]? = nil,
            groups: [Datadog.SLOHistoryMonitor]? = nil,
            monitors: [Datadog.SLOHistoryMonitor]? = nil,
            overall: Datadog.SLOHistorySLIData? = nil,
            series: Datadog.SLOHistoryMetrics? = nil,
            thresholds: [String: Datadog.SLOThreshold]? = nil,
            toTs: Int64? = nil,
            type: Datadog.SLOHistoryResponseData.TypeValue? = nil,
            typeId: Int32? = nil
        ) {
            self.fromTs = fromTs
            self.groupBy = groupBy
            self.groups = groups
            self.monitors = monitors
            self.overall = overall
            self.series = series
            self.thresholds = thresholds
            self.toTs = toTs
            self.type = type
            self.typeId = typeId
        }
    }
}

extension Datadog.SLOHistoryResponseData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "metric": .metric
            case "monitor": .monitor
            case "time_slice": .timeSlice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metric: "metric"
        case .monitor: "monitor"
        case .timeSlice: "time_slice"
        case .other(let value): value
        }
    }
}

extension Datadog.SLOHistoryResponseData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metric
        case monitor
        case timeSlice
        case other(String)
    }
}
