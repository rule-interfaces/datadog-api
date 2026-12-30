public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormulaAndFunctionApmResourceStatsQueryDefinition: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.FormulaAndFunctionApmResourceStatsQueryDefinition.DataSource
        public var env: String
        public var name: String
        public var service: String
        public var stat: Datadog.FormulaAndFunctionApmResourceStatsQueryDefinition.Stat
        public var crossOrgUuids: [String]?
        public var groupBy: [String]?
        public var operationName: String?
        public var primaryTagName: String?
        public var primaryTagValue: String?
        public var resourceName: String?

        public init(
            env: String,
            name: String,
            service: String,
            stat: Datadog.FormulaAndFunctionApmResourceStatsQueryDefinition.Stat,
            crossOrgUuids: [String]? = nil,
            groupBy: [String]? = nil,
            operationName: String? = nil,
            primaryTagName: String? = nil,
            primaryTagValue: String? = nil,
            resourceName: String? = nil
        ) {
            self.env = env
            self.name = name
            self.service = service
            self.stat = stat
            self.crossOrgUuids = crossOrgUuids
            self.groupBy = groupBy
            self.operationName = operationName
            self.primaryTagName = primaryTagName
            self.primaryTagValue = primaryTagValue
            self.resourceName = resourceName
            self.dataSource = .apmResourceStats
        }

        private init(
            dataSource: Datadog.FormulaAndFunctionApmResourceStatsQueryDefinition.DataSource,
            env: String,
            name: String,
            service: String,
            stat: Datadog.FormulaAndFunctionApmResourceStatsQueryDefinition.Stat,
            crossOrgUuids: [String]?,
            groupBy: [String]?,
            operationName: String?,
            primaryTagName: String?,
            primaryTagValue: String?,
            resourceName: String?
        ) {
            self.dataSource = dataSource
            self.env = env
            self.name = name
            self.service = service
            self.stat = stat
            self.crossOrgUuids = crossOrgUuids
            self.groupBy = groupBy
            self.operationName = operationName
            self.primaryTagName = primaryTagName
            self.primaryTagValue = primaryTagValue
            self.resourceName = resourceName
        }
    }
}

extension Datadog.FormulaAndFunctionApmResourceStatsQueryDefinition.DataSource {
    public var description: String { rawValue }
}

extension Datadog.FormulaAndFunctionApmResourceStatsQueryDefinition.Stat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "errors": .errors
            case "error_rate": .errorRate
            case "hits": .hits
            case "latency_avg": .latencyAvg
            case "latency_distribution": .latencyDistribution
            case "latency_max": .latencyMax
            case "latency_p50": .latencyP50
            case "latency_p75": .latencyP75
            case "latency_p90": .latencyP90
            case "latency_p95": .latencyP95
            case "latency_p99": .latencyP99
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .errors: "errors"
        case .errorRate: "error_rate"
        case .hits: "hits"
        case .latencyAvg: "latency_avg"
        case .latencyDistribution: "latency_distribution"
        case .latencyMax: "latency_max"
        case .latencyP50: "latency_p50"
        case .latencyP75: "latency_p75"
        case .latencyP90: "latency_p90"
        case .latencyP95: "latency_p95"
        case .latencyP99: "latency_p99"
        case .other(let value): value
        }
    }
}

extension Datadog.FormulaAndFunctionApmResourceStatsQueryDefinition {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apmResourceStats = "apm_resource_stats"
    }
}

extension Datadog.FormulaAndFunctionApmResourceStatsQueryDefinition {
    public enum Stat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case errors
        case errorRate
        case hits
        case latencyAvg
        case latencyDistribution
        case latencyMax
        case latencyP50
        case latencyP75
        case latencyP90
        case latencyP95
        case latencyP99
        case other(String)
    }
}
