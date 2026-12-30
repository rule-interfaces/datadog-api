public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_5
public import Datadog_Types_9
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Monitor: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var type: Datadog.Monitor.TypeValue
        public var assets: [Datadog.MonitorAsset]?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var creator: Datadog.V1Creator?
        public var deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var draftStatus: Datadog.Monitor.DraftStatus?
        public var id: Int64?
        public var matchingDowntimes: [Datadog.MatchingDowntime]?
        public var message: String?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var multi: Bool?
        public var name: String?
        public var options: Datadog.MonitorOptions?
        public var overallState: Datadog.Monitor.OverallState?
        public var priority: Int64?
        public var restrictedRoles: [String]?
        public var state: Datadog.MonitorState?
        public var tags: [String]?

        @inline(never)
        public init(
            query: String,
            type: Datadog.Monitor.TypeValue,
            assets: [Datadog.MonitorAsset]? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creator: Datadog.V1Creator? = nil,
            deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            draftStatus: Datadog.Monitor.DraftStatus? = nil,
            id: Int64? = nil,
            matchingDowntimes: [Datadog.MatchingDowntime]? = nil,
            message: String? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            multi: Bool? = nil,
            name: String? = nil,
            options: Datadog.MonitorOptions? = nil,
            overallState: Datadog.Monitor.OverallState? = nil,
            priority: Int64? = nil,
            restrictedRoles: [String]? = nil,
            state: Datadog.MonitorState? = nil,
            tags: [String]? = nil
        ) {
            self.query = query
            self.type = type
            self.assets = assets
            self.created = created
            self.creator = creator
            self.deleted = deleted
            self.draftStatus = draftStatus
            self.id = id
            self.matchingDowntimes = matchingDowntimes
            self.message = message
            self.modified = modified
            self.multi = multi
            self.name = name
            self.options = options
            self.overallState = overallState
            self.priority = priority
            self.restrictedRoles = restrictedRoles
            self.state = state
            self.tags = tags
        }
    }
}

extension Datadog.Monitor.DraftStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "published": .published
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .published: "published"
        case .other(let value): value
        }
    }
}

extension Datadog.Monitor.OverallState {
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

extension Datadog.Monitor.TypeValue {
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

extension Datadog.Monitor {
    public enum DraftStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case published
        case other(String)
    }
}

extension Datadog.Monitor {
    public enum OverallState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Datadog.Monitor {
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
