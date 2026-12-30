public import Datadog_Types_1
public import Datadog_Types_5
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorSearchResult: Hashable, Sendable, JSON.Coded {
        public var classification: String?
        public var creator: Datadog.V1Creator?
        public var id: Int64?
        public var lastTriggeredTs: Int64?
        public var metrics: [String]?
        public var name: String?
        public var notifications: [Datadog.MonitorSearchResultNotification]?
        public var orgId: Int64?
        public var qualityIssues: [String]?
        public var query: String?
        public var scopes: [String]?
        public var status: Datadog.MonitorSearchResult.Status?
        public var tags: [String]?
        public var type: Datadog.MonitorSearchResult.TypeValue?

        public init(
            classification: String? = nil,
            creator: Datadog.V1Creator? = nil,
            id: Int64? = nil,
            lastTriggeredTs: Int64? = nil,
            metrics: [String]? = nil,
            name: String? = nil,
            notifications: [Datadog.MonitorSearchResultNotification]? = nil,
            orgId: Int64? = nil,
            qualityIssues: [String]? = nil,
            query: String? = nil,
            scopes: [String]? = nil,
            status: Datadog.MonitorSearchResult.Status? = nil,
            tags: [String]? = nil,
            type: Datadog.MonitorSearchResult.TypeValue? = nil
        ) {
            self.classification = classification
            self.creator = creator
            self.id = id
            self.lastTriggeredTs = lastTriggeredTs
            self.metrics = metrics
            self.name = name
            self.notifications = notifications
            self.orgId = orgId
            self.qualityIssues = qualityIssues
            self.query = query
            self.scopes = scopes
            self.status = status
            self.tags = tags
            self.type = type
        }
    }
}

extension Datadog.MonitorSearchResult.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Alert": .alert
            case "Ignored": .ignored
            case "No Data": .noData
            case "OK": .ok
            case "Skipped": .skipped
            case "Unknown": .unknown
            case "Warn": .warn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alert: "Alert"
        case .ignored: "Ignored"
        case .noData: "No Data"
        case .ok: "OK"
        case .skipped: "Skipped"
        case .unknown: "Unknown"
        case .warn: "Warn"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorSearchResult.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "composite": .composite
            case "event alert": .eventAlert
            case "log alert": .logAlert
            case "metric alert": .metricAlert
            case "process alert": .processAlert
            case "query alert": .queryAlert
            case "rum alert": .rumAlert
            case "service check": .serviceCheck
            case "synthetics alert": .syntheticsAlert
            case "trace-analytics alert": .traceAnalyticsAlert
            case "slo alert": .sloAlert
            case "event-v2 alert": .eventV2Alert
            case "audit alert": .auditAlert
            case "ci-pipelines alert": .ciPipelinesAlert
            case "ci-tests alert": .ciTestsAlert
            case "error-tracking alert": .errorTrackingAlert
            case "database-monitoring alert": .databaseMonitoringAlert
            case "network-performance alert": .networkPerformanceAlert
            case "cost alert": .costAlert
            case "data-quality alert": .dataQualityAlert
            case "network-path alert": .networkPathAlert
            case "data-jobs alert": .dataJobsAlert
            case "llm-observability alert": .llmObservabilityAlert
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .composite: "composite"
        case .eventAlert: "event alert"
        case .logAlert: "log alert"
        case .metricAlert: "metric alert"
        case .processAlert: "process alert"
        case .queryAlert: "query alert"
        case .rumAlert: "rum alert"
        case .serviceCheck: "service check"
        case .syntheticsAlert: "synthetics alert"
        case .traceAnalyticsAlert: "trace-analytics alert"
        case .sloAlert: "slo alert"
        case .eventV2Alert: "event-v2 alert"
        case .auditAlert: "audit alert"
        case .ciPipelinesAlert: "ci-pipelines alert"
        case .ciTestsAlert: "ci-tests alert"
        case .errorTrackingAlert: "error-tracking alert"
        case .databaseMonitoringAlert: "database-monitoring alert"
        case .networkPerformanceAlert: "network-performance alert"
        case .costAlert: "cost alert"
        case .dataQualityAlert: "data-quality alert"
        case .networkPathAlert: "network-path alert"
        case .dataJobsAlert: "data-jobs alert"
        case .llmObservabilityAlert: "llm-observability alert"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorSearchResult {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alert
        case ignored
        case noData
        case ok
        case skipped
        case unknown
        case warn
        case other(String)
    }
}

extension Datadog.MonitorSearchResult {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case composite
        case eventAlert
        case logAlert
        case metricAlert
        case processAlert
        case queryAlert
        case rumAlert
        case serviceCheck
        case syntheticsAlert
        case traceAnalyticsAlert
        case sloAlert
        case eventV2Alert
        case auditAlert
        case ciPipelinesAlert
        case ciTestsAlert
        case errorTrackingAlert
        case databaseMonitoringAlert
        case networkPerformanceAlert
        case costAlert
        case dataQualityAlert
        case networkPathAlert
        case dataJobsAlert
        case llmObservabilityAlert
        case other(String)
    }
}
