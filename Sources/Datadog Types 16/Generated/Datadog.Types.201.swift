public import Coder
public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_12
public import Datadog_Types_14
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseAttributes: Hashable, Sendable, JSON.Coded {
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var assignedAgentId: String?
        public var attributes: [String: [String]]?
        public var closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var creationSource: String?
        public var customAttributes: [String: Datadog.CustomAttributeValue]?
        public var description: String?
        public var dueDate: String?
        public var incidentId: String?
        public var insights: [Datadog.CaseInsight]?
        public var jiraIssue: Datadog.JiraIssue?
        public var key: String?
        public var linearIssue: Datadog.LinearIssue?
        public var mergeStatus: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var priority: Datadog.CaseAttributes.Priority?
        public var publicId: String?
        public var securityResolvedReason: String?
        public var serviceNowTicket: Datadog.ServiceNowTicket?
        public var servicenowTicket: Datadog.ServiceNowTicket?
        public var status: Datadog.CaseAttributes.Status?
        public var statusGroup: Datadog.CaseAttributes.StatusGroup?
        public var statusName: String?
        public var title: String?
        public var type: String?
        public var typeId: String?

        @inline(never)
        public init(
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            assignedAgentId: String? = nil,
            attributes: [String: [String]]? = nil,
            closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creationSource: String? = nil,
            customAttributes: [String: Datadog.CustomAttributeValue]? = nil,
            description: String? = nil,
            dueDate: String? = nil,
            incidentId: String? = nil,
            insights: [Datadog.CaseInsight]? = nil,
            jiraIssue: Datadog.JiraIssue? = nil,
            key: String? = nil,
            linearIssue: Datadog.LinearIssue? = nil,
            mergeStatus: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            priority: Datadog.CaseAttributes.Priority? = nil,
            publicId: String? = nil,
            securityResolvedReason: String? = nil,
            serviceNowTicket: Datadog.ServiceNowTicket? = nil,
            servicenowTicket: Datadog.ServiceNowTicket? = nil,
            status: Datadog.CaseAttributes.Status? = nil,
            statusGroup: Datadog.CaseAttributes.StatusGroup? = nil,
            statusName: String? = nil,
            title: String? = nil,
            type: String? = nil,
            typeId: String? = nil
        ) {
            self.archivedAt = archivedAt
            self.assignedAgentId = assignedAgentId
            self.attributes = attributes
            self.closedAt = closedAt
            self.createdAt = createdAt
            self.creationSource = creationSource
            self.customAttributes = customAttributes
            self.description = description
            self.dueDate = dueDate
            self.incidentId = incidentId
            self.insights = insights
            self.jiraIssue = jiraIssue
            self.key = key
            self.linearIssue = linearIssue
            self.mergeStatus = mergeStatus
            self.modifiedAt = modifiedAt
            self.priority = priority
            self.publicId = publicId
            self.securityResolvedReason = securityResolvedReason
            self.serviceNowTicket = serviceNowTicket
            self.servicenowTicket = servicenowTicket
            self.status = status
            self.statusGroup = statusGroup
            self.statusName = statusName
            self.title = title
            self.type = type
            self.typeId = typeId
        }
    }
}

extension Datadog.CaseAttributes.Priority {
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

extension Datadog.CaseAttributes.Status {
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

extension Datadog.CaseAttributes.StatusGroup {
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

extension Datadog.CaseAttributes {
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

extension Datadog.CaseAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case inProgress
        case closed
        case other(String)
    }
}

extension Datadog.CaseAttributes {
    public enum StatusGroup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sgOpen
        case sgInProgress
        case sgClosed
        case other(String)
    }
}
