public import Datadog_Types_1
public import Datadog_Types_4
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListStreamQuery: Hashable, Sendable, JSON.Coded {
        public var dataSource: Datadog.ListStreamQuery.DataSource
        public var queryString: String
        public var assigneeUuids: [String]?
        public var clusteringPatternFieldPath: String?
        public var compute: [Datadog.ListStreamComputeItems]?
        public var eventSize: Datadog.ListStreamQuery.EventSize?
        public var groupBy: [Datadog.ListStreamGroupByItems]?
        public var indexes: [String]?
        public var persona: Datadog.ListStreamQuery.Persona?
        public var sort: Datadog.WidgetFieldSort?
        public var states: [Datadog.ListStreamQuery.States]?
        public var storage: String?
        public var suspectedCauses: [String]?
        public var teamHandles: [String]?
        public var version: String?

        public init(
            dataSource: Datadog.ListStreamQuery.DataSource,
            queryString: String,
            assigneeUuids: [String]? = nil,
            clusteringPatternFieldPath: String? = nil,
            compute: [Datadog.ListStreamComputeItems]? = nil,
            eventSize: Datadog.ListStreamQuery.EventSize? = nil,
            groupBy: [Datadog.ListStreamGroupByItems]? = nil,
            indexes: [String]? = nil,
            persona: Datadog.ListStreamQuery.Persona? = nil,
            sort: Datadog.WidgetFieldSort? = nil,
            states: [Datadog.ListStreamQuery.States]? = nil,
            storage: String? = nil,
            suspectedCauses: [String]? = nil,
            teamHandles: [String]? = nil,
            version: String? = nil
        ) {
            self.dataSource = dataSource
            self.queryString = queryString
            self.assigneeUuids = assigneeUuids
            self.clusteringPatternFieldPath = clusteringPatternFieldPath
            self.compute = compute
            self.eventSize = eventSize
            self.groupBy = groupBy
            self.indexes = indexes
            self.persona = persona
            self.sort = sort
            self.states = states
            self.storage = storage
            self.suspectedCauses = suspectedCauses
            self.teamHandles = teamHandles
            self.version = version
        }
    }
}

extension Datadog.ListStreamQuery.DataSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "logs_stream": .logsStream
            case "audit_stream": .auditStream
            case "ci_pipeline_stream": .ciPipelineStream
            case "ci_test_stream": .ciTestStream
            case "rum_issue_stream": .rumIssueStream
            case "apm_issue_stream": .apmIssueStream
            case "trace_stream": .traceStream
            case "logs_issue_stream": .logsIssueStream
            case "logs_pattern_stream": .logsPatternStream
            case "logs_transaction_stream": .logsTransactionStream
            case "event_stream": .eventStream
            case "rum_stream": .rumStream
            case "llm_observability_stream": .llmObservabilityStream
            case "issue_stream": .issueStream
            case "security_runtime_stream": .securityRuntimeStream
            case "security_signals_stream": .securitySignalsStream
            case "incidents_stream": .incidentsStream
            case "case_stream": .caseStream
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .logsStream: "logs_stream"
        case .auditStream: "audit_stream"
        case .ciPipelineStream: "ci_pipeline_stream"
        case .ciTestStream: "ci_test_stream"
        case .rumIssueStream: "rum_issue_stream"
        case .apmIssueStream: "apm_issue_stream"
        case .traceStream: "trace_stream"
        case .logsIssueStream: "logs_issue_stream"
        case .logsPatternStream: "logs_pattern_stream"
        case .logsTransactionStream: "logs_transaction_stream"
        case .eventStream: "event_stream"
        case .rumStream: "rum_stream"
        case .llmObservabilityStream: "llm_observability_stream"
        case .issueStream: "issue_stream"
        case .securityRuntimeStream: "security_runtime_stream"
        case .securitySignalsStream: "security_signals_stream"
        case .incidentsStream: "incidents_stream"
        case .caseStream: "case_stream"
        case .other(let value): value
        }
    }
}

extension Datadog.ListStreamQuery.EventSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "s": .s
            case "l": .l
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .s: "s"
        case .l: "l"
        case .other(let value): value
        }
    }
}

extension Datadog.ListStreamQuery.Persona {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "browser": .browser
            case "mobile": .mobile
            case "backend": .backend
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .browser: "browser"
        case .mobile: "mobile"
        case .backend: "backend"
        case .other(let value): value
        }
    }
}

extension Datadog.ListStreamQuery.States {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "IGNORED": .ignored
            case "ACKNOWLEDGED": .acknowledged
            case "RESOLVED": .resolved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .ignored: "IGNORED"
        case .acknowledged: "ACKNOWLEDGED"
        case .resolved: "RESOLVED"
        case .other(let value): value
        }
    }
}

extension Datadog.ListStreamQuery {
    public enum DataSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logsStream
        case auditStream
        case ciPipelineStream
        case ciTestStream
        case rumIssueStream
        case apmIssueStream
        case traceStream
        case logsIssueStream
        case logsPatternStream
        case logsTransactionStream
        case eventStream
        case rumStream
        case llmObservabilityStream
        case issueStream
        case securityRuntimeStream
        case securitySignalsStream
        case incidentsStream
        case caseStream
        case other(String)
    }
}

extension Datadog.ListStreamQuery {
    public enum EventSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s
        case l
        case other(String)
    }
}

extension Datadog.ListStreamQuery {
    public enum Persona: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case browser
        case mobile
        case backend
        case other(String)
    }
}

extension Datadog.ListStreamQuery {
    public enum States: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case ignored
        case acknowledged
        case resolved
        case other(String)
    }
}
