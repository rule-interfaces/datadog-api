public import Coder
public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_2
public import Datadog_Types_5
public import Datadog_Types_9
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension DatadogContracts23.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Monitor: Monitor.Interface, Sendable {
        public protocol Interface {
            var canDelete: DatadogContracts23.V1.Monitor.CanDelete { get }
            var groups: DatadogContracts23.V1.Monitor.Groups { get }
            var search: DatadogContracts23.V1.Monitor.Search { get }
            var validate: DatadogContracts23.V1.Monitor.Validate { get }
            var downtimes: DatadogContracts23.V1.Monitor.Downtimes { get }
            func list(_ query: DatadogContracts23.V1.Monitor.Request.ListQuery) async throws(Datadog.Failure) -> [Datadog.Monitor]
            func create(_ request: DatadogContracts23.V1.Monitor.Request.Create) async throws(Datadog.Failure) -> Datadog.Monitor
            func get(monitorId: Int64, _ query: DatadogContracts23.V1.Monitor.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.Monitor
            func update(monitorId: Int64, _ request: DatadogContracts23.V1.Monitor.Request.Update) async throws(Datadog.Failure) -> Datadog.Monitor
            func delete(monitorId: Int64, _ query: DatadogContracts23.V1.Monitor.Request.DeleteQuery) async throws(Datadog.Failure) -> Datadog.DeletedMonitor
            func validateMonitorId(monitorId: Int64, _ request: DatadogContracts23.V1.Monitor.Request.ValidateMonitorId) async throws(Datadog.Failure) -> JSON
        }
    }
}

extension DatadogContracts23.V1.Monitor: HTTP.Interface {}

extension DatadogContracts23.V1.Monitor.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/monitor"
        HTTP.Query.form(DatadogContracts23.V1.Monitor.Request.ListQuery.self)
    }
}

extension DatadogContracts23.V1.Monitor.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/monitor"
        HTTP.Body.json(DatadogContracts23.V1.Monitor.Request.Create.self)
    }
}

extension DatadogContracts23.V1.Monitor.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/monitor/can_delete", "api/v1/monitor/search")
        "api/v1/monitor"
        \.monitorId
        HTTP.Query.form(DatadogContracts23.V1.Monitor.Request.GetQuery.self)
    }
}

extension DatadogContracts23.V1.Monitor.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/monitor"
        \.monitorId
        HTTP.Body.json(DatadogContracts23.V1.Monitor.Request.Update.self)
    }
}

extension DatadogContracts23.V1.Monitor.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/monitor"
        \.monitorId
        HTTP.Query.form(DatadogContracts23.V1.Monitor.Request.DeleteQuery.self)
    }
}

extension DatadogContracts23.V1.Monitor.ValidateMonitorId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/monitor"
        \.monitorId
        "validate"
        HTTP.Body.json(DatadogContracts23.V1.Monitor.Request.ValidateMonitorId.self)
    }
}

extension DatadogContracts23.V1.Monitor {
    public enum Request {}
}

extension DatadogContracts23.V1.Monitor.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var groupStates: String?
        public var name: String?
        public var tags: String?
        public var monitorTags: String?
        public var withDowntimes: Bool?
        public var idOffset: Int64?
        public var page: Int64?
        public var pageSize: Int32?

        public init(
            groupStates: String? = nil,
            name: String? = nil,
            tags: String? = nil,
            monitorTags: String? = nil,
            withDowntimes: Bool? = nil,
            idOffset: Int64? = nil,
            page: Int64? = nil,
            pageSize: Int32? = nil
        ) {
            self.groupStates = groupStates
            self.name = name
            self.tags = tags
            self.monitorTags = monitorTags
            self.withDowntimes = withDowntimes
            self.idOffset = idOffset
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension DatadogContracts23.V1.Monitor.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var type: DatadogContracts23.V1.Monitor.Request.Create.TypeValue
        public var assets: [Datadog.MonitorAsset]?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var creator: Datadog.V1Creator?
        public var deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var draftStatus: DatadogContracts23.V1.Monitor.Request.Create.DraftStatus?
        public var id: Int64?
        public var matchingDowntimes: [Datadog.MatchingDowntime]?
        public var message: String?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var multi: Bool?
        public var name: String?
        public var options: Datadog.MonitorOptions?
        public var overallState: DatadogContracts23.V1.Monitor.Request.Create.OverallState?
        public var priority: Int64?
        public var restrictedRoles: [String]?
        public var state: Datadog.MonitorState?
        public var tags: [String]?

        @inline(never)
        public init(
            query: String,
            type: DatadogContracts23.V1.Monitor.Request.Create.TypeValue,
            assets: [Datadog.MonitorAsset]? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creator: Datadog.V1Creator? = nil,
            deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            draftStatus: DatadogContracts23.V1.Monitor.Request.Create.DraftStatus? = nil,
            id: Int64? = nil,
            matchingDowntimes: [Datadog.MatchingDowntime]? = nil,
            message: String? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            multi: Bool? = nil,
            name: String? = nil,
            options: Datadog.MonitorOptions? = nil,
            overallState: DatadogContracts23.V1.Monitor.Request.Create.OverallState? = nil,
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

extension DatadogContracts23.V1.Monitor.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var groupStates: String?
        public var withDowntimes: Bool?
        public var withAssets: Bool?

        public init(groupStates: String? = nil, withDowntimes: Bool? = nil, withAssets: Bool? = nil) {
            self.groupStates = groupStates
            self.withDowntimes = withDowntimes
            self.withAssets = withAssets
        }
    }
}

extension DatadogContracts23.V1.Monitor.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var assets: [Datadog.MonitorAsset]?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var creator: Datadog.V1Creator?
        public var deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var draftStatus: DatadogContracts23.V1.Monitor.Request.Update.DraftStatus?
        public var id: Int64?
        public var message: String?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var multi: Bool?
        public var name: String?
        public var options: Datadog.MonitorOptions?
        public var overallState: DatadogContracts23.V1.Monitor.Request.Update.OverallState?
        public var priority: Int64?
        public var query: String?
        public var restrictedRoles: [String]?
        public var state: Datadog.MonitorState?
        public var tags: [String]?
        public var type: DatadogContracts23.V1.Monitor.Request.Update.TypeValue?

        @inline(never)
        public init(
            assets: [Datadog.MonitorAsset]? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creator: Datadog.V1Creator? = nil,
            deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            draftStatus: DatadogContracts23.V1.Monitor.Request.Update.DraftStatus? = nil,
            id: Int64? = nil,
            message: String? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            multi: Bool? = nil,
            name: String? = nil,
            options: Datadog.MonitorOptions? = nil,
            overallState: DatadogContracts23.V1.Monitor.Request.Update.OverallState? = nil,
            priority: Int64? = nil,
            query: String? = nil,
            restrictedRoles: [String]? = nil,
            state: Datadog.MonitorState? = nil,
            tags: [String]? = nil,
            type: DatadogContracts23.V1.Monitor.Request.Update.TypeValue? = nil
        ) {
            self.assets = assets
            self.created = created
            self.creator = creator
            self.deleted = deleted
            self.draftStatus = draftStatus
            self.id = id
            self.message = message
            self.modified = modified
            self.multi = multi
            self.name = name
            self.options = options
            self.overallState = overallState
            self.priority = priority
            self.query = query
            self.restrictedRoles = restrictedRoles
            self.state = state
            self.tags = tags
            self.type = type
        }
    }
}

extension DatadogContracts23.V1.Monitor.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var force: String?

        public init(force: String? = nil) {
            self.force = force
        }
    }
}

extension DatadogContracts23.V1.Monitor.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateMonitorId: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var type: DatadogContracts23.V1.Monitor.Request.ValidateMonitorId.TypeValue
        public var assets: [Datadog.MonitorAsset]?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var creator: Datadog.V1Creator?
        public var deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var draftStatus: DatadogContracts23.V1.Monitor.Request.ValidateMonitorId.DraftStatus?
        public var id: Int64?
        public var matchingDowntimes: [Datadog.MatchingDowntime]?
        public var message: String?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var multi: Bool?
        public var name: String?
        public var options: Datadog.MonitorOptions?
        public var overallState: DatadogContracts23.V1.Monitor.Request.ValidateMonitorId.OverallState?
        public var priority: Int64?
        public var restrictedRoles: [String]?
        public var state: Datadog.MonitorState?
        public var tags: [String]?

        @inline(never)
        public init(
            query: String,
            type: DatadogContracts23.V1.Monitor.Request.ValidateMonitorId.TypeValue,
            assets: [Datadog.MonitorAsset]? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creator: Datadog.V1Creator? = nil,
            deleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            draftStatus: DatadogContracts23.V1.Monitor.Request.ValidateMonitorId.DraftStatus? = nil,
            id: Int64? = nil,
            matchingDowntimes: [Datadog.MatchingDowntime]? = nil,
            message: String? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            multi: Bool? = nil,
            name: String? = nil,
            options: Datadog.MonitorOptions? = nil,
            overallState: DatadogContracts23.V1.Monitor.Request.ValidateMonitorId.OverallState? = nil,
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

extension DatadogContracts23.V1.Monitor.Request.Create.DraftStatus {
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

extension DatadogContracts23.V1.Monitor.Request.Create.OverallState {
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

extension DatadogContracts23.V1.Monitor.Request.Create.TypeValue {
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

extension DatadogContracts23.V1.Monitor.Request.Create {
    public enum DraftStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case published
        case other(String)
    }
}

extension DatadogContracts23.V1.Monitor.Request.Create {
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

extension DatadogContracts23.V1.Monitor.Request.Create {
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

extension DatadogContracts23.V1.Monitor.Request.Update.DraftStatus {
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

extension DatadogContracts23.V1.Monitor.Request.Update.OverallState {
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

extension DatadogContracts23.V1.Monitor.Request.Update.TypeValue {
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

extension DatadogContracts23.V1.Monitor.Request.Update {
    public enum DraftStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case published
        case other(String)
    }
}

extension DatadogContracts23.V1.Monitor.Request.Update {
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

extension DatadogContracts23.V1.Monitor.Request.Update {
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

extension DatadogContracts23.V1.Monitor.Request.ValidateMonitorId.DraftStatus {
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

extension DatadogContracts23.V1.Monitor.Request.ValidateMonitorId.OverallState {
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

extension DatadogContracts23.V1.Monitor.Request.ValidateMonitorId.TypeValue {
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

extension DatadogContracts23.V1.Monitor.Request.ValidateMonitorId {
    public enum DraftStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case published
        case other(String)
    }
}

extension DatadogContracts23.V1.Monitor.Request.ValidateMonitorId {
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

extension DatadogContracts23.V1.Monitor.Request.ValidateMonitorId {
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
