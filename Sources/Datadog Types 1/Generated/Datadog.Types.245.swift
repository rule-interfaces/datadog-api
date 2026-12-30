public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApmMetricsQuery: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.ApmMetricsQuery.DataSource
        public var name: String
        public var stat: Datadog.ApmMetricsQuery.Stat
        public var crossOrgUuids: [String]?
        public var groupBy: [String]?
        public var operationMode: String?
        public var operationName: String?
        public var peerTags: [String]?
        public var queryFilter: String?
        public var resourceHash: String?
        public var resourceName: String?
        public var service: String?
        public var spanKind: Datadog.ApmMetricsQuery.SpanKind?

        public init(
            name: String,
            stat: Datadog.ApmMetricsQuery.Stat,
            crossOrgUuids: [String]? = nil,
            groupBy: [String]? = nil,
            operationMode: String? = nil,
            operationName: String? = nil,
            peerTags: [String]? = nil,
            queryFilter: String? = nil,
            resourceHash: String? = nil,
            resourceName: String? = nil,
            service: String? = nil,
            spanKind: Datadog.ApmMetricsQuery.SpanKind? = nil
        ) {
            self.name = name
            self.stat = stat
            self.crossOrgUuids = crossOrgUuids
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
            dataSource: Datadog.ApmMetricsQuery.DataSource,
            name: String,
            stat: Datadog.ApmMetricsQuery.Stat,
            crossOrgUuids: [String]?,
            groupBy: [String]?,
            operationMode: String?,
            operationName: String?,
            peerTags: [String]?,
            queryFilter: String?,
            resourceHash: String?,
            resourceName: String?,
            service: String?,
            spanKind: Datadog.ApmMetricsQuery.SpanKind?
        ) {
            self.dataSource = dataSource
            self.name = name
            self.stat = stat
            self.crossOrgUuids = crossOrgUuids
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

extension Datadog.ApmMetricsQuery.DataSource {
    public var description: String { rawValue }
}

extension Datadog.ApmMetricsQuery.SpanKind {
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

extension Datadog.ApmMetricsQuery.Stat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error_rate": .errorRate
            case "errors": .errors
            case "errors_per_second": .errorsPerSecond
            case "hits": .hits
            case "hits_per_second": .hitsPerSecond
            case "apdex": .apdex
            case "latency_avg": .latencyAvg
            case "latency_max": .latencyMax
            case "latency_p50": .latencyP50
            case "latency_p75": .latencyP75
            case "latency_p90": .latencyP90
            case "latency_p95": .latencyP95
            case "latency_p99": .latencyP99
            case "latency_p999": .latencyP999
            case "latency_distribution": .latencyDistribution
            case "total_time": .totalTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .errorRate: "error_rate"
        case .errors: "errors"
        case .errorsPerSecond: "errors_per_second"
        case .hits: "hits"
        case .hitsPerSecond: "hits_per_second"
        case .apdex: "apdex"
        case .latencyAvg: "latency_avg"
        case .latencyMax: "latency_max"
        case .latencyP50: "latency_p50"
        case .latencyP75: "latency_p75"
        case .latencyP90: "latency_p90"
        case .latencyP95: "latency_p95"
        case .latencyP99: "latency_p99"
        case .latencyP999: "latency_p999"
        case .latencyDistribution: "latency_distribution"
        case .totalTime: "total_time"
        case .other(let value): value
        }
    }
}

extension Datadog.ApmMetricsQuery {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apmMetrics = "apm_metrics"
    }
}

extension Datadog.ApmMetricsQuery {
    public enum SpanKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case consumer
        case server
        case client
        case producer
        case `internal`
        case other(String)
    }
}

extension Datadog.ApmMetricsQuery {
    public enum Stat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case errorRate
        case errors
        case errorsPerSecond
        case hits
        case hitsPerSecond
        case apdex
        case latencyAvg
        case latencyMax
        case latencyP50
        case latencyP75
        case latencyP90
        case latencyP95
        case latencyP99
        case latencyP999
        case latencyDistribution
        case totalTime
        case other(String)
    }
}
