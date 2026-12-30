public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormulaAndFunctionApmDependencyStatsQueryDefinition: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.FormulaAndFunctionApmDependencyStatsQueryDefinition.DataSource
        public var env: String
        public var name: String
        public var operationName: String
        public var resourceName: String
        public var service: String
        public var stat: Datadog.FormulaAndFunctionApmDependencyStatsQueryDefinition.Stat
        public var crossOrgUuids: [String]?
        public var isUpstream: Bool?
        public var primaryTagName: String?
        public var primaryTagValue: String?

        public init(
            env: String,
            name: String,
            operationName: String,
            resourceName: String,
            service: String,
            stat: Datadog.FormulaAndFunctionApmDependencyStatsQueryDefinition.Stat,
            crossOrgUuids: [String]? = nil,
            isUpstream: Bool? = nil,
            primaryTagName: String? = nil,
            primaryTagValue: String? = nil
        ) {
            self.env = env
            self.name = name
            self.operationName = operationName
            self.resourceName = resourceName
            self.service = service
            self.stat = stat
            self.crossOrgUuids = crossOrgUuids
            self.isUpstream = isUpstream
            self.primaryTagName = primaryTagName
            self.primaryTagValue = primaryTagValue
            self.dataSource = .apmDependencyStats
        }

        private init(
            dataSource: Datadog.FormulaAndFunctionApmDependencyStatsQueryDefinition.DataSource,
            env: String,
            name: String,
            operationName: String,
            resourceName: String,
            service: String,
            stat: Datadog.FormulaAndFunctionApmDependencyStatsQueryDefinition.Stat,
            crossOrgUuids: [String]?,
            isUpstream: Bool?,
            primaryTagName: String?,
            primaryTagValue: String?
        ) {
            self.dataSource = dataSource
            self.env = env
            self.name = name
            self.operationName = operationName
            self.resourceName = resourceName
            self.service = service
            self.stat = stat
            self.crossOrgUuids = crossOrgUuids
            self.isUpstream = isUpstream
            self.primaryTagName = primaryTagName
            self.primaryTagValue = primaryTagValue
        }
    }
}

extension Datadog.FormulaAndFunctionApmDependencyStatsQueryDefinition.DataSource {
    public var description: String { rawValue }
}

extension Datadog.FormulaAndFunctionApmDependencyStatsQueryDefinition.Stat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "avg_duration": .avgDuration
            case "avg_root_duration": .avgRootDuration
            case "avg_spans_per_trace": .avgSpansPerTrace
            case "error_rate": .errorRate
            case "pct_exec_time": .pctExecTime
            case "pct_of_traces": .pctOfTraces
            case "total_traces_count": .totalTracesCount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .avgDuration: "avg_duration"
        case .avgRootDuration: "avg_root_duration"
        case .avgSpansPerTrace: "avg_spans_per_trace"
        case .errorRate: "error_rate"
        case .pctExecTime: "pct_exec_time"
        case .pctOfTraces: "pct_of_traces"
        case .totalTracesCount: "total_traces_count"
        case .other(let value): value
        }
    }
}

extension Datadog.FormulaAndFunctionApmDependencyStatsQueryDefinition {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apmDependencyStats = "apm_dependency_stats"
    }
}

extension Datadog.FormulaAndFunctionApmDependencyStatsQueryDefinition {
    public enum Stat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avgDuration
        case avgRootDuration
        case avgSpansPerTrace
        case errorRate
        case pctExecTime
        case pctOfTraces
        case totalTracesCount
        case other(String)
    }
}
