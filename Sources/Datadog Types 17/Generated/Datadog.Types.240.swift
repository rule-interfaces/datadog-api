public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueCaseAttributes: Hashable, Sendable, JSON.Coded {
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var creationSource: String?
        public var description: String?
        public var dueDate: String?
        public var insights: [Datadog.IssueCaseInsight]?
        public var jiraIssue: Datadog.IssueCaseJiraIssue?
        public var key: String?
        public var linearIssue: Datadog.IssueCaseLinearIssue?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var priority: Datadog.IssueCaseAttributes.Priority?
        public var status: Datadog.IssueCaseAttributes.Status?
        public var statusGroup: Datadog.IssueCaseAttributes.StatusGroup?
        public var statusName: String?
        public var title: String?
        public var type: String?

        public init(
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creationSource: String? = nil,
            description: String? = nil,
            dueDate: String? = nil,
            insights: [Datadog.IssueCaseInsight]? = nil,
            jiraIssue: Datadog.IssueCaseJiraIssue? = nil,
            key: String? = nil,
            linearIssue: Datadog.IssueCaseLinearIssue? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            priority: Datadog.IssueCaseAttributes.Priority? = nil,
            status: Datadog.IssueCaseAttributes.Status? = nil,
            statusGroup: Datadog.IssueCaseAttributes.StatusGroup? = nil,
            statusName: String? = nil,
            title: String? = nil,
            type: String? = nil
        ) {
            self.archivedAt = archivedAt
            self.closedAt = closedAt
            self.createdAt = createdAt
            self.creationSource = creationSource
            self.description = description
            self.dueDate = dueDate
            self.insights = insights
            self.jiraIssue = jiraIssue
            self.key = key
            self.linearIssue = linearIssue
            self.modifiedAt = modifiedAt
            self.priority = priority
            self.status = status
            self.statusGroup = statusGroup
            self.statusName = statusName
            self.title = title
            self.type = type
        }
    }
}

extension Datadog.IssueCaseAttributes.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_DEFINED": .notDefined
            case "P1": .p1
            case "P2": .p2
            case "P3": .p3
            case "P4": .p4
            case "P5": .p5
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notDefined: "NOT_DEFINED"
        case .p1: "P1"
        case .p2: "P2"
        case .p3: "P3"
        case .p4: "P4"
        case .p5: "P5"
        case .other(let value): value
        }
    }
}

extension Datadog.IssueCaseAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "IN_PROGRESS": .inProgress
            case "CLOSED": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .inProgress: "IN_PROGRESS"
        case .closed: "CLOSED"
        case .other(let value): value
        }
    }
}

extension Datadog.IssueCaseAttributes.StatusGroup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SG_OPEN": .sgOpen
            case "SG_IN_PROGRESS": .sgInProgress
            case "SG_CLOSED": .sgClosed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sgOpen: "SG_OPEN"
        case .sgInProgress: "SG_IN_PROGRESS"
        case .sgClosed: "SG_CLOSED"
        case .other(let value): value
        }
    }
}

extension Datadog.IssueCaseAttributes {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notDefined
        case p1
        case p2
        case p3
        case p4
        case p5
        case other(String)
    }
}

extension Datadog.IssueCaseAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case inProgress
        case closed
        case other(String)
    }
}

extension Datadog.IssueCaseAttributes {
    public enum StatusGroup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sgOpen
        case sgInProgress
        case sgClosed
        case other(String)
    }
}
