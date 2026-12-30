public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormulaAndFunctionApmMetricsQueryDefinition: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.FormulaAndFunctionApmMetricsQueryDefinition.DataSource
        public var name: String
        public var stat: Datadog.FormulaAndFunctionApmMetricsQueryDefinition.Stat
        public var groupBy: [String]?
        public var operationMode: String?
        public var operationName: String?
        public var peerTags: [String]?
        public var queryFilter: String?
        public var resourceHash: String?
        public var resourceName: String?
        public var service: String?
        public var spanKind: Datadog.FormulaAndFunctionApmMetricsQueryDefinition.SpanKind?

        public init(
            name: String,
            stat: Datadog.FormulaAndFunctionApmMetricsQueryDefinition.Stat,
            groupBy: [String]? = nil,
            operationMode: String? = nil,
            operationName: String? = nil,
            peerTags: [String]? = nil,
            queryFilter: String? = nil,
            resourceHash: String? = nil,
            resourceName: String? = nil,
            service: String? = nil,
            spanKind: Datadog.FormulaAndFunctionApmMetricsQueryDefinition.SpanKind? = nil
        ) {
            self.name = name
            self.stat = stat
            self.groupBy = groupBy
            self.operationMode = operationMode
            self.operationName = operationName
            self.peerTags = peerTags
            self.queryFilter = queryFilter
            self.resourceHash = resourceHash
            self.resourceName = resourceName
            self.service = service
            self.spanKind = spanKind
            self.dataSource = .apmMetrics
        }

        private init(
            dataSource: Datadog.FormulaAndFunctionApmMetricsQueryDefinition.DataSource,
            name: String,
            stat: Datadog.FormulaAndFunctionApmMetricsQueryDefinition.Stat,
            groupBy: [String]?,
            operationMode: String?,
            operationName: String?,
            peerTags: [String]?,
            queryFilter: String?,
            resourceHash: String?,
            resourceName: String?,
            service: String?,
            spanKind: Datadog.FormulaAndFunctionApmMetricsQueryDefinition.SpanKind?
        ) {
            self.dataSource = dataSource
            self.name = name
            self.stat = stat
            self.groupBy = groupBy
            self.operationMode = operationMode
            self.operationName = operationName
            self.peerTags = peerTags
            self.queryFilter = queryFilter
            self.resourceHash = resourceHash
            self.resourceName = resourceName
            self.service = service
            self.spanKind = spanKind
        }
    }
}

extension Datadog.FormulaAndFunctionApmMetricsQueryDefinition.DataSource {
    public var description: String { rawValue }
}

extension Datadog.FormulaAndFunctionApmMetricsQueryDefinition.SpanKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "consumer": .consumer
            case "server": .server
            case "client": .client
            case "producer": .producer
            case "internal": .`internal`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .consumer: "consumer"
        case .server: "server"
        case .client: "client"
        case .producer: "producer"
        case .`internal`: "internal"
        case .other(let value): value
        }
    }
}

extension Datadog.FormulaAndFunctionApmMetricsQueryDefinition.Stat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "errors": .errors
            case "error_rate": .errorRate
            case "errors_per_second": .errorsPerSecond
            case "latency_avg": .latencyAvg
            case "latency_max": .latencyMax
            case "latency_p50": .latencyP50
            case "latency_p75": .latencyP75
            case "latency_p90": .latencyP90
            case "latency_p95": .latencyP95
            case "latency_p99": .latencyP99
            case "latency_p999": .latencyP999
            case "latency_distribution": .latencyDistribution
            case "hits": .hits
            case "hits_per_second": .hitsPerSecond
            case "total_time": .totalTime
            case "apdex": .apdex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .errors: "errors"
        case .errorRate: "error_rate"
        case .errorsPerSecond: "errors_per_second"
        case .latencyAvg: "latency_avg"
        case .latencyMax: "latency_max"
        case .latencyP50: "latency_p50"
        case .latencyP75: "latency_p75"
        case .latencyP90: "latency_p90"
        case .latencyP95: "latency_p95"
        case .latencyP99: "latency_p99"
        case .latencyP999: "latency_p999"
        case .latencyDistribution: "latency_distribution"
        case .hits: "hits"
        case .hitsPerSecond: "hits_per_second"
        case .totalTime: "total_time"
        case .apdex: "apdex"
        case .other(let value): value
        }
    }
}

extension Datadog.FormulaAndFunctionApmMetricsQueryDefinition {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apmMetrics = "apm_metrics"
    }
}

extension Datadog.FormulaAndFunctionApmMetricsQueryDefinition {
    public enum SpanKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consumer
        case server
        case client
        case producer
        case `internal`
        case other(String)
    }
}

extension Datadog.FormulaAndFunctionApmMetricsQueryDefinition {
    public enum Stat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case errors
        case errorRate
        case errorsPerSecond
        case latencyAvg
        case latencyMax
        case latencyP50
        case latencyP75
        case latencyP90
        case latencyP95
        case latencyP99
        case latencyP999
        case latencyDistribution
        case hits
        case hitsPerSecond
        case totalTime
        case apdex
        case other(String)
    }
}
